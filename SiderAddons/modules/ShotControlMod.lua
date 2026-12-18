-- Shot Control Mod for SP Football Life 2027 (FL_2027.exe 27.1.2 only).
-- Shot Type "Basic" = Advanced aiming with inverted height, "Advanced" = unchanged, "Manual" = custom stick profile.

-- Two startup sites; no frame callback or live code patching on keys.

-- Hooks installed only during module initialization; keys change RW data only.

local m={version="1.0.0"}

local ROOT="content\\shot-control-mod\\"

local root,K,mbi,base,state,caves

local installed=false

local enabled=false

local manual=false
local raw_input=true -- fixed: Manual height always reads the left stick directly (no key toggle)

local status="OFF: not initialized"

local held={}

local frames,notes=0,0

local function hex(s)return(s:gsub('..',function(x)return string.char(tonumber(x,16))end))end

local PAYLOADS={route={blob=hex("0fb641059c52415041514152415349bb887766554433221141834308014189432085c0741983f8020f85fa00000041f74304020000000f84ec000000eb0e41f74304010000000f84dc00000049ba9988776655443322498d92c4078b0048395424307465498d92c80b8b0048395424307457498d928d138b004839542430744983f8020f859f000000498d92e7a5510048395424300f858d0000004885ed0f8484000000488b55284885d2747b440fb6024181f8f8000000736e4183e07f4183f85675644183436c01498b92c83d6f034885d274534c8b8a800100004d85c974474983c1684531c04c39c9740f4983c17441ffc04183f81872eeeb2c418b51b883fa157723458943244189532883f80274074183435c01eb054183436001b8010000004183430c01415b415a415941585a9dc3"),patches={state=16,base=78}},height={blob=hex("9c50515241504151415241534883ec60440f112424440f116c2410440f11742420440f117c24300fae5c244048b8887766554433221183401001837804000f849a05000049b99988776655443322498d9167a08b0048399424580100000f857b050000488b8c24700100004885c90f846a050000498d91f0fb60024839110f855a050000488b8c24500100004885c90f84490500008b512083fa180f833d0500004d8b89c83d6f034d85c90f842d0500004d8b89800100004d85c90f841d050000486bd2744901d1418b512083fa150f87090500003b51240f8500050000410fb6516d85d2741883fa020f85ee040000f74004020000000f84e1040000eb5af74004010000000f84d2040000f3440f10bc2468010000f3440f106f04450f2eff0f8ab8040000450f2eed0f8aae040000f3440f11682cf3450f58fff3450f5cfdf3440f117f04f3440f1178308340640183401401e985040000c780cc00000000000000c780dc0000000000000083b8b000000000747b50515241504151415241534881ec880000000f114424200f114c24300f115424400f115c24500f116424600f116c24704889c1488b90c0000000448b402449bbbbaa99887766554441ffd30f104424200f104c24300f105424400f105c24500f106424600f106c24704881c488000000415b415a415941585a595883b8b000000000740d83b8cc000000010f85d7030000f3440f10bc2468010000450f2eff0f8ac3030000440f2f78480f86b8030000440f2f78540f87ad0300000f2eff0f8aa40300000f2f78480f869a0300000f2f78440f8790030000f3440f10a42478010000450f2ee40f8a7c030000440f2f60480f8271030000440f2f60440f8766030000488b8c24880100004885c90f8455030000f3440f1029450f2eed0f8a46030000440f2f68480f823b030000440f2f68440f8730030000f3450f5ce5440f2f60487306f3440f586044440f2f60447206f3440f5c6044f3440f11a0a4000000f3440f59a080000000f3410f2ccc81f9201c00000f83ee020000f3440f2ae9f3450f5ce5f3440f1164244467448d41014181f8201c000072034531c0f3440f10a42480010000450f2ee40f8ab8020000440f2f60480f82ad020000440f2f60580f87a2020000f3440f11a0a000000083b8b000000000741c83b8cc000000017513f3440f10a0c8000000c780dc00000001000000f3440f11a0d4000000f3440f59a084000000f3410f2cd481fa000100007205baff000000f3440f2aeaf3450f5ce5f3440f116424484c8b58704d85db0f84320200004869d200e100004901d34d8d14cb4f8d1cc3f3450f1022f3450f102bf3450f5cecf3440f596c2444f3450f58e5f3450f10aa00e10000f3450f10bb00e10000f3450f5cfdf3440f597c2444f3450f58eff3450f5cecf3440f596c2448f3450f58e5450f2ee40f8ac7010000440f2f60480f82bc010000440f2f60580f87b1010000f3440f11a0ac000000f3440f10ac2468010000f3440f11a8a8000000f3440f59a42468010000f3440f596050f3440f1164244c83b8dc00000001754bf3440f10a0a0000000f3440f59a084000000f3410f2cd481fa000100007205baff000000f3440f2aeaf3450f5ce5f3440f116424484c8b58704869d200e100004901d34d8d14cb4f8d1cc3f3450f106204f3450f106b04f3450f5cecf3440f596c2444f3450f58e5f3450f10aa04e10000f3450f10bb04e10000f3450f5cfdf3440f597c2444f3450f58eff3450f5cecf3440f596c2448f3450f58e5450f2ee40f8acf000000440f2fa0880000000f82c1000000440f2f60580f87b6000000f3440f11a094000000f3410f59fcf3440f107f04f3440f11782cf3440f107c244cf3440f117f04f3440f11783083b8dc0000000175078380d8000000018b90dc0000008990f4000000f3440f10a0d4000000f3440f11a0f8000000f3440f10a0a0000000f3440f11a0fc00000083406801834014010fae542440440f102424440f106c2410440f10742420440f107c24304883c460415b415a415941585a59589df3440f10354f000000f3450f10def3410f10d6eb2c0fae542440440f102424440f106c2410440f10742420440f107c24304883c460415b415a415941585a59589df30f59bc24f0000000ff2500000000aa998877665544330000803f"),patches={state=46,base=70,helper=1561,raw_helper=438}}}

local SITES={{rva=0xa65870,original=hex("0fb64105c3"),name="route",offset=0,opcode=0xe9},{rva=0x8abee2,original=hex("f30f59bc24f0000000"),name="height",offset=512,opcode=0xe9}}

local function addr(v)if type(v)=="number"then return v end;if type(v)=="cdata"and ffi and ffi.cast then return tonumber(ffi.cast("uintptr_t",v))end end

-- Copy through the OS: invalid/stale addresses fail instead of being dereferenced by LuaJIT.

local function valid_address(p,n)

 return K and type(p)=="number"and p==p and p>=0x10000 and n>0 and n<=4096 and p+n<=0x7fffffffffff

end

local function read(p,n)

 if not valid_address(p,n)then return end

 local buf=ffi.new("uint8_t[?]",n);local got=ffi.new("size_t[1]")

 if K.SSHT_ReadProcessMemory(ffi.cast("void*",-1),ffi.cast("void*",p),buf,n,got)==0 or tonumber(got[0])~=n then return end

 return ffi.string(buf,n)

end

local SCALAR_TYPES={u64="uint64_t[1]",u32="uint32_t[1]",i32="int32_t[1]",f="float[1]"}

local function num(p,t,n)

 if not valid_address(p,n)or not SCALAR_TYPES[t]then return end

 local buf=ffi.new(SCALAR_TYPES[t]);local got=ffi.new("size_t[1]")

 if ffi.sizeof(buf)~=n or K.SSHT_ReadProcessMemory(ffi.cast("void*",-1),ffi.cast("void*",p),buf,n,got)==0 or tonumber(got[0])~=n then return end

 return tonumber(buf[0])

end



local function file(p)local f=io.open(p,"rb");if not f then return end local s=f:read("*a");f:close();return s end

local function report(s)status=s;log("ShotControlMod: "..s)end

local function set_active(on,manual_on)

 enabled=on and installed

 manual=manual_on and installed or false

 if state then ffi.cast("uint32_t*",state+4)[0]=(enabled and 1 or 0)+(manual and 2 or 0)end

 report("Basic="..(enabled and "ON: inverted height"or"OFF").." | Manual="..(manual and "ON: custom shot profile"or"OFF").." | Advanced original")

end

local function code_write(p,s)

 local old=ffi.new("uint32_t[1]");local discard=ffi.new("uint32_t[1]")

 if K.SSHT_VirtualProtect(ffi.cast("void*",p),#s,0x40,old)==0 then return false end

 ffi.copy(ffi.cast("void*",p),s,#s)

 local flushed=K.SSHT_FlushInstructionCache(ffi.cast("void*",-1),ffi.cast("void*",p),#s)~=0

 local restored=K.SSHT_VirtualProtect(ffi.cast("void*",p),#s,old[0],discard)~=0

 return flushed and restored and read(p,#s)==s

end

local function near_allocation()

 local size=num(base+0x3c,"u32",4);local imageSize=size and num(base+size+0x50,"u32",4)

 if not imageSize then return end

 local first=math.floor((base+imageSize+65535)/65536)*65536

 for i=0,15 do

  local hint=first+i*0x1000000

  if K.SSHT_VirtualQuery(ffi.cast("void*",hint),mbi,ffi.sizeof(mbi))~=0 and mbi.State==0x10000 then

   local p=addr(K.SSHT_VirtualAlloc(ffi.cast("void*",hint),8192,0x3000,0x40))

   if p and p~=0 then

    local fits=true

    for _,s in ipairs(SITES)do local rel=p+s.offset-(base+s.rva+5);if rel< -2147483648 or rel>2147483647 then fits=false end end

    if fits then return p end

    K.SSHT_VirtualFree(ffi.cast("void*",p),0,0x8000)

   end

  end

 end

end

local function install()

 local p=addr(memory.search_process(hex("f30f1044247c4889442428f30f11442420e8c91bffff")))

 if not p then report("UNSUPPORTED native getter; restart if previous test is loaded");return end

 base=p-0x8ba051

 local pe=num(base+0x3c,"u32",4)

 if read(base,2)~="MZ"or not pe or pe>4096 or read(base+pe,4)~="PE\0\0"or num(base+pe+8,"u32",4)~=1600050367 or num(base+pe+0x50,"u32",4)~=465199104 then report("UNSUPPORTED EXE");return end

 if read(base+0x8abe33,21)~=hex("f30f59c8f30f1003f30f59caf30f588c24c8000000")or read(base+0x8abee2,21)~=hex("f30f59bc24f00000004c8d9c24b0000000498b5b10")then report("REFUSED: old deep shooting hooks/conflict");return end

 for _,s in ipairs(SITES)do if read(base+s.rva,#s.original)~=s.original then report("REFUSED conflicting native site");return end end

 for _,rva in ipairs({0x8b07bf,0x8b0bc3,0x8b1388,0x51a5e2})do

  local relative=base+0xa65870-(base+rva+5)

  if read(base+rva,5)~=string.char(0xe8)..memory.pack("i32",relative)then report("REFUSED native routing caller");return end

 end

 caves=near_allocation();if not caves then report("OFF: no near allocation; no fallback hooks");return end

 state=addr(K.SSHT_VirtualAlloc(nil,4096,0x3000,4));if not state or state==0 then report("OFF: RW state allocation failed");return end

 ffi.fill(ffi.cast("void*",state),256,0)
 ffi.cast("uint32_t*",state+176)[0]=raw_input and 1 or 0
 ffi.cast("uint64_t*",state+184)[0]=addr(K.SSHT_ReadProcessMemory)
 ffi.cast("uint64_t*",state+192)[0]=base
 ffi.copy(ffi.cast("void*",state+240),memory.pack("f",32767),4)
 local raw_resolver=hex("4157415641554154565755534881ece8030000660f7fb424d00300004889ce48b9080001000080ffff488baeb80000004585c00f94c04885ed410f95c74120c74c8da2580a7f034c8d2c0a4981c5580a7e03488dba685bac02488d82a058ac0248898424c0000000488d828877ac0248898424b8000000488d826076ac024889442470488d82f870ac024889442468488d825870ac0248894424604881c2d881ac024889542450660feff631db488d415048898424c800000031c048898424b0000000c786cc0000000000000041beec0000004584ff0f84cf0a000048c74424280000000048b8080001000080ffff4939c50f82860a0000488d442428488944242041b90800000048c7c1ffffffff4c89e24c8d8424d0000000ffd585c00f845a0a000048837c2428080f854e0a0000488b9424d000000048c74424280000000048b8080001000080ffff4801d048055000ffff483b8424c80000000f821c0a0000488d442428488944242041b95800000048c7c1ffffffff48899424a80000004c8d8424d0000000ffd585c00f84eb09000048837c2428580f85df0900004839bc24d00000000f85d1090000488b9424180100004c8b8424200100004c89c04829d00f86b5090000483d000200000f87a909000083e0070f85a009000048c74424280000000048b9080001000080ffff488d041148050000ffff4839c80f827a0900004c89842498000000488d442428488944242041b90800000048c7c1ffffffff48899424a00000004c8d8424d0000000ffd585c00f844109000048837c2428080f8535090000488b9424d000000048c74424280000000048b9080001000080ffff488d041148056800ffff4883c1684839c80f8203090000488d442428488944242041b97000000048c7c1ffffffff48899424900000004c8d8424d0000000ffd585c00f84d208000048837c2428700f85c6080000488b8424c000000048398424d00000000f85b008000080bc243e010000000f85a2080000488b9424e800000048c74424280000000048b9080001000080ffff488d041148059000ffff4881c1900000004839c80f826d080000488d442428488944242041b99800000048c7c1ffffffff48899424800000004c8d8424d0000000ffd585c00f843c08000048817c2428980000000f852d080000488b8424b800000048398424d00000000f85170800004889bc2488000000488b8c2450010000488bbc245801000048897c24584829cf0f86f10700004881ff800000000f87e407000089f883e0070f85d907000048c7442428000000004881f9000001000f82c30700004889f848894c244848b9ffffffffff7f00004831c8488b5424484839c20f87a0070000488d442428488944242048c7c1ffffffff4c8d8424d00200004989f9ffd585c00f847a07000048397c24280f856f070000488b44244848394424580f84930700004c896c24784c8964244044887c243b48897424304531e4eb150f1f8400000000004983c4084939fc0f83d80100004a8b9424d002000048c74424280000000048b9080001000080ffff488d041148058000ffff4c8db1800000004c39f00f82ef060000488d442428488944242041b98800000048c7c1ffffffff4c8d8424d0000000ffd585c00f84c606000048817c2428880000000f85b7060000488b44247048398424d00000000f85a4060000488bb4245001000048c74424280000000048b9080001000080ffff488d04314805d000ffff4c8da9d00000004c39e80f826f060000488d442428488944242041b9d800000048c7c1ffffffff4889f24c8d8424d0000000ffd585c00f844306000048817c2428d80000000f8534060000488b8424d0000000483b4424680f84f0feffff483b4424600f85160600004c8bbc24a001000048c74424280000000048b9080001000080ffff4a8d04394805ac00ffff488d99ac0000004839d80f82e1050000488d442428488944242041b9b400000048c7c1ffffffff4c89fa4c8d8424d0010000ffd585c00f84b505000048817c2428b40000000f85a6050000488b44245048398424d00100000f859305000083bc2480020000000f8554feffff8b8424f40100008944243c3b8424680200000f8569010000f30f7eb424700200004983c4084939fc0f8299010000488b5424408b7c243ceb1c4531ffb00131f631ff84c041beec000000488b5424400f858505000048c744242800000000488d442428488944242041b90800000048c7c1ffffffff4c8d8424d0000000ffd585c00f84fa00000048837c2428080f85ee000000488b9424a800000048399424d00000000f85d800000048c7442428000000004883c248488d442428488944242041b91000000048c7c1ffffffff4c8d8424d0000000ffd585c00f84a200000048837c2428100f8596000000488b9424a000000048399424d00000000f8580000000488b84249800000048398424d8000000756e48c744242800000000488d442428488944242041b90800000048c7c1ffffffff4c8d8424d0000000ffd585c0744048837c2428087538488b94249000000048399424d0000000752648c74424280000000048b9080001000080ffff488d041148051800ffff4839c80f83e0010000f68424b000000001b001488b742430bb00000000440fb67c243b4c8b6424404c8b6c2478488bbc24880000000f841cf9ffffe9150400004983c40831c04939fc0f83b50300004a8b9424d002000048c74424280000000048b8080001000080ffff4801d048058000ffff4c39f00f8291030000488d442428488944242041b98800000048c7c1ffffffff4c8d8424d0000000ffd585c00f846803000048817c2428880000000f8559030000488b44247048398424d00000000f8546030000488b94245001000048c74424280000000048b8080001000080ffff4801d04805d000ffff4c39e80f8219030000488d442428488944242041b9d800000048c7c1ffffffff4c8d8424d0000000ffd585c00f84f002000048817c2428d80000000f85e1020000488b8424d0000000483b4424680f8401ffffff483b4424600f85c3020000488b9424a001000048c74424280000000048b8080001000080ffff4801d04805ac00ffff4839d80f8296020000488d442428488944242041b9b400000048c7c1ffffffff4c8d8424d0010000ffd585c00f846d02000048817c2428b40000000f855e020000488b44245048398424d00100000f854b02000083bc2480020000000f8570feffff8b8424f40100003b8424680200000f8525feffffe9870200004883c218488d442428488944242041b90800000048c7c1ffffffff4c8d8424d0000000ffd585c00f84f3fdffff48837c2428080f85e7fdffff488b94248000000048399424d00000000f85d1fdffff48c74424280000000048b9080001000080ffff488d041148058800ffff4883c1084839c80f82a7fdffff4883ea80488d442428488944242041b91000000048c7c1ffffffff4c8d8424d0000000ffd585c00f847afdffff48837c242810488b4424480f8569fdffff48398424d00000000f855bfdffff488b44245848398424d80000000f8548fdffff48c74424280000000048b9080001000080ffff488d04314805d000ffff4839c80f8222fdffff4881c6d0000000488d442428488944242041b90800000048c7c1ffffffff4889f24c8d8424d0000000ffd585c00f84effcffff48837c2428080f85e3fcffff4c39bc24d00000000f85d5fcffff48c74424280000000048b9080001000080ffff4a8d04394805ac00ffff4881c1ac0000004839c80f82a8fcffff488d442428488944242041b9b400000048c7c1ffffffff4c89fa4c8d8424d0010000ffd585c00f847cfcffff48817c2428b40000000f856dfcffff488b44245048398424d00100000f855afcffff83bc2480020000000f854cfcffff39bc24f40100000f853ffcffff39bc24680200000f8532fcfffff30f7e842470020000660f75c6f20f70c050660f70c050660f50c0a8010f840ffcffffd0e80f8407fcffffeb7a8b7c243ce9bdfaffff488b74243031db41beec000000b8030000008986cc00000042ff043689d80f28b424d00300004881c4e80300005b5d5f5e415c415d415e415fc3b802000000ebd1b805000000ebcab80600000041beec000000ebbdb805000000488b74243031dbebafb804000000488b74243031dbebdc660f7ef0480fbfc0660fc5ce01480fbfc9480fafc0480fafc94801c10f57c0f3480f2ac1f30f51c0488b742430f30f104e58f30f1096f0000000f30f5ec2f30f5dc8f30f118ec8000000f20f70c660660f72e0100f5bc00f14d20f5ec20f1386e00000008b8424f00100008986d000000041bee8000000b801000000bb01000000e91bffffff")
 ffi.copy(ffi.cast("void*",caves+4096),raw_resolver,#raw_resolver)
 if read(caves+4096,#raw_resolver)~=raw_resolver then report("OFF raw reader code verification failed");return end

 local tableBytes=file(root.."profile-table.bin")

 local expectedHeader=file(root.."profile-header.bin")
 if not expectedHeader or #expectedHeader~=64 or expectedHeader:sub(1,24)~=hex("4153485030343000201c0000000100000200000000000000")or expectedHeader:sub(57,64)~=string.rep(string.char(0),8)then report("OFF: missing/wrong configured profile header");return end
 if not tableBytes or #tableBytes~=14803264 or tableBytes:sub(1,64)~=expectedHeader then report("OFF: missing/wrong configured profile table");return end

 local tablePage=addr(K.SSHT_VirtualAlloc(nil,#tableBytes-64,0x3000,4))

 if not tablePage or tablePage==0 then report("OFF: profile allocation failed");return end

 ffi.copy(ffi.cast("void*",tablePage),tableBytes:sub(65),#tableBytes-64)

 local tableOld=ffi.new("uint32_t[1]")

 if K.SSHT_VirtualProtect(ffi.cast("void*",tablePage),#tableBytes-64,2,tableOld)==0 then report("OFF: profile read-only protection failed");return end

 ffi.cast("uint64_t*",state+112)[0]=tablePage

 ffi.copy(ffi.cast("void*",state+128),memory.pack("f",20)..memory.pack("f",256)..memory.pack("f",-1),12)



 ffi.copy(ffi.cast("void*",state+80),memory.pack("f",2)..memory.pack("f",3)..memory.pack("f",1),12)

 ffi.copy(ffi.cast("void*",state+64),memory.pack("f",180)..memory.pack("f",360)..memory.pack("f",0),12)

 for _,s in ipairs(SITES)do

  local spec=PAYLOADS[s.name];local b=spec.blob

  for key,at in pairs(spec.patches)do

   local val=key=="state"and state or key=="base"and base or key=="raw_helper"and caves+4096 or base+0x8abeeb

   b=b:sub(1,at)..memory.pack("u64",val)..b:sub(at+9)

  end

  ffi.copy(ffi.cast("void*",caves+s.offset),b,#b)

  if read(caves+s.offset,#b)~=b then report("OFF cave readback failed");return end

  s.patch=string.char(s.opcode)..memory.pack("i32",caves+s.offset-(base+s.rva+5))..string.rep(string.char(0x90),#s.original-5)

 end

 local old=ffi.new("uint32_t[1]")

 if K.SSHT_FlushInstructionCache(ffi.cast("void*",-1),ffi.cast("void*",caves),8192)==0 or K.SSHT_VirtualProtect(ffi.cast("void*",caves),8192,0x20,old)==0 then report("OFF executable page protection/cache failed");return end

 local done={}

 for _,s in ipairs(SITES)do

  if read(base+s.rva,#s.original)~=s.original or not code_write(base+s.rva,s.patch)then

   for _,prior in ipairs(done)do if read(base+prior.rva,5)==prior.patch then code_write(base+prior.rva,prior.original)end end

   report("OFF installation failed/rolled back; restart required");return

  end

  done[#done+1]=s

 end

 installed=true;set_active(true,true);report("READY ON: Basic inverted | Manual custom profile | F6/F7 toggle | F8 both OFF; Advanced original")

end

function m.key_down(ctx,key)

 if held[key]then return end;held[key]=true

 if key==0x75 and installed then set_active(not enabled,manual)

 elseif key==0x76 and installed then set_active(enabled,not manual)

 elseif key==0x77 then set_active(false)end

end

function m.key_up(ctx,key)held[key]=nil end

local function counters()

 if not state then return "No native observations"end

 return string.format("Getter %d; Basic routed %d; Manual routed %d\nHeight Basic %d; Manual %d; manual command binding %d\nNative mode %d; controller %d; actor %d\nNative target height %.4f -> %.4f",num(state+8,"u32",4)or 0,num(state+92,"u32",4)or 0,num(state+96,"u32",4)or 0,num(state+100,"u32",4)or 0,num(state+104,"u32",4)or 0,num(state+108,"u32",4)or 0,num(state+32,"u32",4)or 0,num(state+36,"u32",4)or 0,num(state+40,"u32",4)or 0,num(state+44,"f",4)or 0,num(state+48,"f",4)or 0)

end

local cachedCounters="No native observations"

local lastRefresh=0

local function sample_status()

 local now=K and tonumber(K.SSHT_GetTickCount())or 0

 if lastRefresh==0 or (now-lastRefresh)%4294967296>=500 then

  lastRefresh=now;cachedCounters=counters()

  local text=status.."\nenabled="..(enabled and "1"or"0").."\nmanual="..(manual and "1"or"0").."\n"..cachedCounters

  local f=io.open(root.."status.txt","w");if f then f:write(text,"\n");f:close()end

 end

 return cachedCounters

end

-- Player view (default): plain text; only the shot setting is read (max. once per second). Full diagnostics only with "debug": true in profile.json.
local debug_view=false

local function not_active_reason()

 local function has(prefix)return string.find(status,prefix,1,true)==1 end

 if has("UNSUPPORTED ffi")then return "Sider LuaJIT extensions are off (set luajit.ext.enabled = 1 in sider.ini)"end

 if has("UNSUPPORTED EXE")then return "game version not supported (needs SP Football Life 2027 v1.2)"end

 if has("UNSUPPORTED")then return "game version not supported (needs SP Football Life 2027 v1.2), or another shot mod is already loaded"end

 if has("REFUSED")then return "another mod already changes the same shot code"end

 if has("OFF: load-test disabled")then return "switched off in load-test.txt"end

 if has("OFF: missing/wrong configured profile")then return "mod files missing or damaged (run INSTALL.bat again)"end

 return "could not start (details in sider.log)"

end

-- Shot setting of the human player, taken from the game's own shot-type query (state+32, written by the
-- route cave on every query; the game asks only while a shot is being aimed). Read here at most once per
-- second while the page is visible; nothing is read per frame.
local SETTING_NAMES={[0]="Basic",[1]="Advanced",[2]="Manual"}
local shotSetting=nil
local shotSeen=false
local settingRefresh=0

local function shot_setting()

 if not state then return nil end

 local now=K and tonumber(K.SSHT_GetTickCount())or 0

 if settingRefresh==0 or (now-settingRefresh)%4294967296>=1000 then

  settingRefresh=now

  local calls=num(state+8,"u32",4)

  local value=num(state+32,"u32",4)

  shotSeen=(calls~=nil and calls>0)

  if shotSeen and value then shotSetting=SETTING_NAMES[value]else shotSetting=nil end

 end

 return shotSetting

end

local function player_view()

 if not installed then

  return "Shot Control Mod "..m.version.." - NOT ACTIVE\n"..not_active_reason().."\nThe game runs with its original shooting."

 end

 local setting=shot_setting()

 local function mark(name)if setting==name then return "> "end return "  "end

 return "Shot Control Mod "..m.version.." - active\n"..

  "Your shot setting: "..(setting and (setting.." (last shot)")or(shotSeen and "unknown"or"unknown (take a shot to detect it)")).."\n"..

  mark("Basic").."Basic shooting:    "..(enabled and "ON - aims like Advanced, but shot height is reversed"or"OFF - original game").."   [F6: on/off]\n"..

  mark("Manual").."Manual shooting:   "..(manual and "ON - shot height follows your left stick (default profile)"or"OFF - original game").."   [F7: on/off]\n"..

  mark("Advanced").."Advanced shooting: unchanged (original game)\n"..

  "[F8] turn Basic and Manual changes off (back to original)"

end

function m.overlay_on(ctx)

 if not debug_view then return player_view()end

 return "Shot Control Mod v"..m.version.." (debug)\n"..status.."\nF6 Basic ON/OFF | F7 Manual ON/OFF | F8 both OFF\n".."\nManual height from raw stick (fixed ON); last raw read status="..tostring((state and num(state+204,"u32",4))or 0).." (1 = OK, other = silent fallback to the game's stick value)".."\n"..sample_status().."\nDiagnostics sampled only while this page is visible."

end

-- Read-only diagnostics: counters are written to the Sider log on every team change.
local diagN=0
function m.set_teams(ctx,home,away)
 diagN=diagN+1
 local c=counters()
 c=c:gsub("\n"," | ")
 log("ShotControlMod DIAG "..diagN.." teams="..tostring(home).."/"..tostring(away).." enabled="..(enabled and "1"or"0").." manual="..(manual and "1"or"0").." raw="..(raw_input and "1"or"0").." :: "..c)
end
function m.init(ctx)

 root=ctx.sider_dir..ROOT

 debug_view=string.find(file(root.."profile.json")or"",'"debug"%s*:%s*true')~=nil

 ctx.register("overlay_on",m.overlay_on);ctx.register("set_teams",m.set_teams);ctx.register("key_down",m.key_down);ctx.register("key_up",m.key_up)

 if not ffi or not ffi.cdef then report("UNSUPPORTED ffi");return end

 ffi.cdef[[typedef struct {void* BaseAddress;void* AllocationBase;uint32_t AllocationProtect;uint16_t PartitionId;size_t RegionSize;uint32_t State;uint32_t Protect;uint32_t Type;} SSHT_MBI;

 size_t SSHT_VirtualQuery(const void*,SSHT_MBI*,size_t) __asm__("VirtualQuery");

 void* SSHT_VirtualAlloc(void*,size_t,uint32_t,uint32_t) __asm__("VirtualAlloc");

 int SSHT_VirtualFree(void*,size_t,uint32_t) __asm__("VirtualFree");

 int SSHT_VirtualProtect(void*,size_t,uint32_t,uint32_t*) __asm__("VirtualProtect");

 int SSHT_FlushInstructionCache(void*,const void*,size_t) __asm__("FlushInstructionCache");

 int SSHT_ReadProcessMemory(void*,const void*,void*,size_t,size_t*) __asm__("ReadProcessMemory");

 uint32_t SSHT_GetTickCount(void) __asm__("GetTickCount");]]

 K=ffi.load("kernel32");mbi=ffi.new("SSHT_MBI")

 if (file(root.."load-test.txt")or""):match("^%s*1%s*$")then install()else report("OFF: load-test disabled; no hooks installed")end

end

-- Scope the blacklist to THIS module's prototypes; global JIT remains enabled.

if jit and jit.off then

 for _,fn in ipairs({addr,valid_address,read,num,file,report,set_active,code_write,near_allocation,install,counters,sample_status,not_active_reason,shot_setting,player_view,m.overlay_on,m.key_down,m.key_up,m.init,m.set_teams})do jit.off(fn,true)end

end

return m

