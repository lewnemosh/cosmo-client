local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local Run=game:GetService("RunService")
local Tw=game:GetService("TweenService")
local CoreGui=game:GetService("CoreGui")
local Lighting=game:GetService("Lighting")
local LP=Players.LocalPlayer
local UP=Vector3.new(0,1,0)
local U2,UO=UDim2.new,UDim2.fromOffset
local RGB=Color3.fromRGB
local V2,V3=Vector2.new,Vector3.new
local TI=TweenInfo.new
local UT,KC,TX=Enum.UserInputType,Enum.KeyCode,Enum.TextXAlignment
if not LP then
warn("[Cosmo Client] run in game")
return
end
if type(_G.__CMCleanup)=="function" then
pcall(_G.__CMCleanup)
end
local C={
top=RGB(26,26,26),bot=RGB(16,16,16),surf=RGB(30,30,30),border=RGB(58,58,58),text=RGB(244,244,244),muted=RGB(142,142,142),accent=RGB(69,137,255),off=RGB(72,72,72),}
local FONT=Enum.Font.Gotham
local FONT_M=Enum.Font.GothamMedium
local FONT_B=Enum.Font.GothamBold
local LANG="en"
local STR={
menu={ en="menu",ru="меню" },fly={ en="Fly",ru="Полёт" },on={ en="enabled",ru="включено" },off={ en="disabled",ru="выключено" },cheats={ en="Cheats",ru="Читы" },msg={ en="Thanks for using Cosmo Client♥️♥️♥️\nIf you liked it, join our Discord server:",ru="Спасибо, что используете Cosmo Client♥️♥️♥️\nЕсли понравилось, заходите в наш ДС сервер:" },copied={ en="Link copied!",ru="Ссылка скопирована!" },noclip={ en="Noclip",ru="Ноклип" },esp={ en="ESP",ru="ESP" },}
local URL="https://discord.gg/9D56Rw6gF"
local function tr(k)
local s=STR[k]
return s and s[LANG] or k
end
local function mk(class,props,parent)
local o=Instance.new(class)
for k,v in pairs(props) do
o[k]=v
end
if parent then
o.Parent=parent
end
return o
end
local function corner(o,r)
mk("UICorner",{ CornerRadius=UDim.new(0,r) },o)
end
local function stroke(o,color,t)
return mk("UIStroke",{
Color=color,Thickness=t or 1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,},o)
end
local gui=mk("ScreenGui",{
ResetOnSpawn=false,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=999999,})
pcall(function()
if type(syn)=="table" and type(syn.protect_gui)=="function" then
syn.protect_gui(gui)
end
end)
local function tpr(p)
local ok=pcall(function()
gui.Parent=p
end)
return ok and gui.Parent==p
end
local atd=false
local pg=LP:FindFirstChildOfClass("PlayerGui")
if not pg then
pcall(function()
pg=LP:WaitForChild("PlayerGui",5)
end)
end
if pg and tpr(pg) then
atd=true
end
if not atd then
pcall(function()
if type(gethui)=="function" then
local h=gethui()
if h and typeof(h)=="Instance" and tpr(h) then
atd=true
end
end
end)
end
if not atd and tpr(CoreGui) then
atd=true
end
if not atd then
warn("[Cosmo Client] attach failed")
return
end
local function vp()
local s=gui.AbsoluteSize
if s.X>0 and s.Y>0 then
return s
end
local cam=workspace.CurrentCamera
if cam then
return cam.ViewportSize
end
return V2(1280,720)
end
local scale=1
local function csc()
local v=vp()
return math.clamp(math.min(v.X/1280,v.Y/640),0.85,2.2)
end
local BW,BH=108,50
local btn=mk("TextButton",{
AnchorPoint=V2(0,0),Size=UO(BW,BH),Position=UO(24,150),BackgroundColor3=RGB(30,30,30),BorderSizePixel=0,AutoButtonColor=false,Text="",Active=true,ZIndex=5,},gui)
corner(btn,15)
stroke(btn,C.border)
local btnScale=mk("UIScale",{ Scale=1 },btn)
local dot=mk("Frame",{
AnchorPoint=V2(0,0.5),Position=U2(0,15,0.5,0),Size=UO(8,8),BackgroundColor3=C.accent,BorderSizePixel=0,},btn)
corner(dot,4)
local blb=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(31,0),Size=U2(1,-31,1,0),Font=FONT_B,TextSize=18,TextColor3=C.text,TextXAlignment=TX.Left,Text="menu",},btn)
local ovl=mk("Frame",{
Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.35,BorderSizePixel=0,Active=true,Visible=false,ZIndex=3,},gui)
local blur=nil
local function sbr(on)
if on then
if not blur or not blur.Parent then
blur=mk("BlurEffect",{ Size=16 },Lighting)
end
else
if blur then
blur:Destroy()
blur=nil
end
end
end
local panel=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Size=UO(320,164),Position=UO(360,240),BackgroundColor3=C.top,BorderSizePixel=0,Visible=false,Active=true,ZIndex=4,},gui)
corner(panel,16)
stroke(panel,C.border)
local pScale=mk("UIScale",{ Scale=1 },panel)
local side=mk("Frame",{ Size=U2(0.21,0,1,0),BackgroundTransparency=1 },panel)
mk("Frame",{
Position=U2(0.21,0,0,0),Size=U2(0,1,1,0),BackgroundColor3=C.border,BackgroundTransparency=0.35,BorderSizePixel=0,},panel)
local main=mk("Frame",{
Position=U2(0.21,0,0,0),Size=U2(0.79,0,1,0),BackgroundTransparency=1,},panel)
mk("TextLabel",{
BackgroundTransparency=1,Position=U2(0,14,0,14),Size=U2(1,-28,0,26),Font=FONT_B,TextSize=22,TextScaled=true,TextColor3=C.text,TextXAlignment=TX.Left,RichText=true,Text='<font color="#4589FF">Cosmo</font> Client',},side)
local ctb=mk("TextButton",{
Position=U2(0,12,0,56),Size=U2(1,-24,0,40),BackgroundColor3=C.surf,BorderSizePixel=0,AutoButtonColor=false,Font=FONT_M,TextSize=16,TextColor3=C.text,Text=tr("cheats"),},side)
corner(ctb,12)
local cts=stroke(ctb,C.border)
local avf=mk("Frame",{
AnchorPoint=V2(0,1),Position=U2(0,20,1,-20),Size=UO(64,64),BackgroundColor3=C.surf,BorderSizePixel=0,},side)
mk("UICorner",{ CornerRadius=UDim.new(1,0) },avf)
stroke(avf,C.accent,2).Transparency=0.25
local avImg=mk("ImageLabel",{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image="rbxthumb://type=AvatarHeadShot&id="..tostring(LP.UserId).."&w=150&h=150",},avf)
mk("UICorner",{ CornerRadius=UDim.new(1,0) },avImg)
local gbt=mk("TextButton",{
AnchorPoint=V2(1,1),Position=U2(1,-10,1,-16),Size=UO(30,30),BackgroundColor3=RGB(32,32,32),BorderSizePixel=0,AutoButtonColor=false,Text="",},side)
corner(gbt,10)
stroke(gbt,C.border)
local gsc=mk("UIScale",{ Scale=1 },gbt)
local gps={}
for i=0,7 do
local a=math.rad(i*45)
local tooth=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Position=U2(0.5,math.cos(a)*10,0.5,math.sin(a)*10),Size=UO(3,6),BackgroundColor3=C.muted,BorderSizePixel=0,Rotation=i*45,},gbt)
corner(tooth,1)
table.insert(gps,tooth)
end
local grg=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Position=U2(0.5,0,0.5,0),Size=UO(16,16),BackgroundTransparency=1,},gbt)
mk("UICorner",{ CornerRadius=UDim.new(1,0) },grg)
local rst=stroke(grg,C.muted,2)
local closeBtn=mk("TextButton",{
AnchorPoint=V2(1,0.5),Position=U2(1,-14,0,32),Size=UO(44,44),BackgroundTransparency=1,Text="×",Font=FONT_M,TextSize=26,TextColor3=C.muted,},main)
mk("Frame",{
Position=U2(0,24,0,64),Size=U2(1,-48,0,1),BackgroundColor3=C.border,BackgroundTransparency=0.25,BorderSizePixel=0,},main)
local function mr(y,key)
local r=mk("TextButton",{
Position=U2(0,24,0,y),Size=U2(1,-48,0,104),BackgroundColor3=C.surf,BorderSizePixel=0,Visible=false,Text="",},main)
corner(r,16)
local rs=stroke(r,C.border)
local lb=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(20,22),Size=U2(1,-160,0,28),Font=FONT_M,TextSize=22,TextColor3=C.text,TextXAlignment=TX.Left,Text=tr(key),},r)
local sc=mk("UIScale",{ Scale=1 },r)
local stt=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(20,54),Size=U2(1,-160,0,22),Font=FONT,TextSize=15,TextColor3=C.muted,TextXAlignment=TX.Left,Text=tr("off"),},r)
local s=mk("Frame",{
AnchorPoint=V2(1,0.5),Position=U2(1,-22,0.5,0),Size=UO(60,36),BackgroundColor3=C.off,BorderSizePixel=0,},r)
corner(s,18)
local k=mk("Frame",{
Position=UO(4,4),Size=UO(28,28),BackgroundColor3=C.text,BorderSizePixel=0,},s)
corner(k,14)
return r,rs,lb,sc,stt,s,k
end
local row,r1s,flb,r1c,status,sw,knob=mr(84,"fly")
local row2,r2s,nlb,r2c,nst,nsw,nkb=mr(200,"noclip")
local row3,r3s,elb,r3c,est,esw,ekb=mr(316,"esp")
local pill=mk("Frame",{
Position=U2(0,24,0,104),Size=U2(1,-48,0,64),BackgroundColor3=RGB(22,22,22),BorderSizePixel=0,Visible=false,},main)
corner(pill,32)
stroke(pill,C.border)
local psc=mk("UIScale",{ Scale=1 },pill)
local thumb=mk("Frame",{
Position=U2(0,4,0,4),Size=U2(0.5,-4,1,-8),BackgroundColor3=C.accent,BorderSizePixel=0,ZIndex=1,},pill)
corner(thumb,28)
local enBtn=mk("TextButton",{
Size=U2(0.5,0,1,0),BackgroundTransparency=1,Text="English",Font=FONT_M,TextSize=18,TextColor3=C.text,ZIndex=2,},pill)
local ruBtn=mk("TextButton",{
Position=U2(0.5,0,0,0),Size=U2(0.5,0,1,0),BackgroundTransparency=1,Text="Русский",Font=FONT_M,TextSize=18,TextColor3=C.muted,ZIndex=2,},pill)
local home=mk("Frame",{
Position=U2(0,24,0,84),Size=U2(1,-48,1,-104),BackgroundTransparency=1,},main)
local hsc=mk("UIScale",{ Scale=1 },home)
local msl=mk("TextLabel",{
BackgroundTransparency=1,AnchorPoint=V2(0.5,0.5),Position=U2(0.5,0,0.5,-26),Size=U2(1,-40,0,64),Font=FONT_M,TextSize=18,TextColor3=C.text,TextWrapped=true,Text=tr("msg"),},home)
local lnk=mk("TextButton",{
BackgroundTransparency=1,AnchorPoint=V2(0.5,0.5),Position=U2(0.5,0,0.5,32),Size=U2(1,-60,0,34),Font=FONT_M,TextSize=18,TextColor3=C.accent,Text=URL,},home)
local open=false
local E=Enum.EasingStyle
local D=Enum.EasingDirection
local tPanel,tOver,tBlur,tBtn,tGear,tThumb,tPill,tRow,tHome,tRow2,tRow3
local function anim(old,obj,time,style,dir,props)
if old then
old:Cancel()
end
local t=Tw:Create(obj,TI(time,style,dir),props)
t:Play()
return t
end
local function fit()
local v=vp()
local m=math.max(10,math.floor(math.min(v.X,v.Y)*0.035))
panel.Position=UO(math.floor(v.X/2),math.floor(v.Y/2))
panel.Size=UO(
math.max(100,(v.X-m*2)/scale),math.max(100,(v.Y-m*2)/scale)
)
end
local function setOpen(v)
open=v
if v then
pcall(fit)
panel.Visible=true
ovl.Visible=true
btn.Visible=false
pScale.Scale=scale*0.9
tPanel=anim(tPanel,pScale,0.24,E.Back,D.Out,{ Scale=scale })
ovl.BackgroundTransparency=1
tOver=anim(tOver,ovl,0.24,E.Quad,D.Out,{ BackgroundTransparency=0.35 })
pcall(function()
sbr(true)
blur.Size=0
tBlur=anim(tBlur,blur,0.24,E.Quad,D.Out,{ Size=16 })
end)
else
tOver=anim(tOver,ovl,0.2,E.Quad,D.In,{ BackgroundTransparency=1 })
tPanel=anim(tPanel,pScale,0.18,E.Quad,D.In,{ Scale=scale*0.9 })
pcall(function()
if blur then
tBlur=anim(tBlur,blur,0.18,E.Quad,D.In,{ Size=0 })
end
end)
task.delay(0.2,function()
if open then
return
end
panel.Visible=false
ovl.Visible=false
pcall(sbr,false)
btn.Visible=true
btnScale.Scale=scale*0.7
tBtn=anim(tBtn,btnScale,0.25,E.Back,D.Out,{ Scale=scale })
end)
end
end
local function toggle()
setOpen(not open)
end
ovl.InputBegan:Connect(function(input)
if input.UserInputType==UT.MouseButton1
or input.UserInputType==UT.Touch then
setOpen(false)
end
end)
closeBtn.Activated:Connect(function()
setOpen(false)
end)
local drg,moved,active=false,false,nil
local start,stp,dsz=Vector2.zero,nil,Vector2.zero
btn.InputBegan:Connect(function(input)
if input.UserInputType~=UT.MouseButton1
and input.UserInputType~=UT.Touch then
return
end
if active then
return
end
drg,moved,active=true,false,input
start=V2(input.Position.X,input.Position.Y)
stp=btn.Position
local a=btn.AbsoluteSize
dsz=V2(a.X,a.Y)
tBtn=anim(tBtn,btnScale,0.1,E.Quad,D.Out,{ Scale=scale*0.92 })
input.Changed:Connect(function()
if input.UserInputState~=Enum.UserInputState.End or active~=input then
return
end
drg,active=false,nil
if not moved then
toggle()
else
tBtn=anim(tBtn,btnScale,0.12,E.Quad,D.Out,{ Scale=scale })
end
end)
end)
UIS.InputChanged:Connect(function(input)
if not drg or not active then
return
end
if active.UserInputType==UT.Touch then
if input~=active then
return
end
elseif input.UserInputType~=UT.MouseMovement then
return
end
local p=V2(input.Position.X,input.Position.Y)
local d=p-start
if not moved and d.Magnitude>math.max(6,6*scale) then
moved=true
end
if not moved then
return
end
local v=vp()
btn.Position=UO(
math.clamp(stp.X.Offset+d.X,0,math.max(0,v.X-dsz.X)),math.clamp(stp.Y.Offset+d.Y,0,math.max(0,v.Y-dsz.Y))
)
end)
local SPEED=55
local flying,flyConn,jumpUntil,controls=false,nil,0,nil
local function gct()
if controls then
return controls
end
pcall(function()
local ps=LP:FindFirstChild("PlayerScripts")
if ps then
local pm=require(ps:WaitForChild("PlayerModule",5))
if pm and pm.GetControls then
controls=pm:GetControls()
end
end
end)
return controls
end
local function rmv(ch)
if not ch then
return
end
for _,d in ipairs(ch:GetDescendants()) do
if d.Name=="CMFlyVel" or d.Name=="CMFlyGyro" then
d:Destroy()
end
end
end
local function spf()
if flyConn then
flyConn:Disconnect()
flyConn=nil
end
local ch=LP.Character
if ch then
rmv(ch)
local hum=ch:FindFirstChildOfClass("Humanoid")
if hum then
hum.PlatformStand=false
pcall(function()
hum:ChangeState(Enum.HumanoidStateType.GettingUp)
end)
end
end
end
local function sfl()
if flyConn then
flyConn:Disconnect()
flyConn=nil
end
local ch=LP.Character
if not ch then
return
end
local hrp=ch:FindFirstChild("HumanoidRootPart")
local hum=ch:FindFirstChildOfClass("Humanoid")
if not hrp or not hum then
return
end
rmv(ch)
hum.PlatformStand=true
local vel=Instance.new("BodyVelocity")
vel.Name="CMFlyVel"
vel.MaxForce=V3(1e5,1e5,1e5)
vel.Velocity=Vector3.zero
vel.Parent=hrp
local gyro=Instance.new("BodyGyro")
gyro.Name="CMFlyGyro"
gyro.MaxTorque=V3(1e5,1e5,1e5)
gyro.P=10000
gyro.D=500
gyro.CFrame=hrp.CFrame
gyro.Parent=hrp
local tco=UIS.TouchEnabled and not UIS.KeyboardEnabled
local ctrl=tco and gct() or nil
flyConn=Run.RenderStepped:Connect(function()
if not vel.Parent or not gyro.Parent or not hrp.Parent or not hum.Parent then
return
end
local cam=workspace.CurrentCamera
if not cam then
return
end
local cc=cam.CFrame
local look,right=cc.LookVector,cc.RightVector
local dir=Vector3.zero
if not tco then
if UIS:IsKeyDown(KC.W) then dir += look end
if UIS:IsKeyDown(KC.S) then dir -= look end
if UIS:IsKeyDown(KC.D) then dir += right end
if UIS:IsKeyDown(KC.A) then dir -= right end
if UIS:IsKeyDown(KC.Space) then dir += UP end
if UIS:IsKeyDown(KC.LeftControl)
or UIS:IsKeyDown(KC.C)
or UIS:IsKeyDown(KC.Q) then
dir -= UP
end
else
local fl=V3(look.X,0,look.Z)
local fr=V3(right.X,0,right.Z)
if fl.Magnitude>0.001 then fl=fl.Unit end
if fr.Magnitude>0.001 then fr=fr.Unit end
local fwd,side=0,0
local mv=Vector3.zero
if ctrl then
local ok,v=pcall(function()
return ctrl:GetMoveVector()
end)
if ok and typeof(v)=="Vector3" then
mv=v
end
end
if mv.Magnitude>0.05 then
fwd,side=-mv.Z,mv.X
else
local md=hum.MoveDirection
if md.Magnitude>0.05 then
fwd,side=md:Dot(fl),md:Dot(fr)
end
end
dir += look*fwd+fr*side
if os.clock()<jumpUntil then
dir += UP
end
end
vel.Velocity=dir.Magnitude>0.001 and dir.Unit*SPEED or Vector3.zero
gyro.CFrame=cc
end)
end
UIS.JumpRequest:Connect(function()
if flying then
jumpUntil=os.clock()+0.25
end
end)
local function efy(ch)
local hum=ch:WaitForChild("Humanoid",5)
ch:WaitForChild("HumanoidRootPart",5)
if not hum then
return
end
task.wait(0.1)
if flying and LP.Character==ch then
sfl()
end
end
local function sfy(v)
flying=v
if v then
local ch=LP.Character
if ch and ch:FindFirstChild("HumanoidRootPart") and ch:FindFirstChildOfClass("Humanoid") then
sfl()
elseif ch then
task.spawn(efy,ch)
end
else
spf()
end
end
LP.CharacterAdded:Connect(function(ch)
if flying then
task.spawn(efy,ch)
end
end)
local noclip,ncc,ncs=false,nil,{}
local function nca()
local ch=LP.Character
if not ch then
return
end
for _,d in ipairs(ch:GetDescendants()) do
if d:IsA("BasePart") then
if ncs[d]==nil then
ncs[d]=d.CanCollide
end
d.CanCollide=false
end
end
end
local function snc()
if ncc then
ncc:Disconnect()
ncc=nil
end
for p,v in pairs(ncs) do
if p and p.Parent then
pcall(function()
p.CanCollide=v
end)
end
end
ncs={}
end
local function setnc(v)
noclip=v
if v then
nca()
if not ncc then
ncc=Run.Stepped:Connect(function()
if noclip then
nca()
end
end)
end
else
snc()
end
end
local esp,eid,ebx=false,0,{}
local function sesp()
esp=false
eid+=1
for _,b in pairs(ebx) do
b:Destroy()
end
ebx={}
end
local function setsp(v)
esp=v
if not v then
sesp()
return
end
eid+=1
local id=eid
task.spawn(function()
while esp and id==eid do
for _,p in ipairs(Players:GetPlayers()) do
if p~=LP then
local ch=p.Character
local hrp=ch and ch:FindFirstChild("HumanoidRootPart")
if hrp then
local b=ebx[p]
if not b or b.Parent~=hrp then
if b then
b:Destroy()
end
b=mk("BoxHandleAdornment",{ Adornee=hrp,Size=hrp.Size+V3(0.2,0.2,0.2),Color3=Color3.new(1,1,1),Transparency=0.4,AlwaysOnTop=true,ZIndex=5 },hrp)
ebx[p]=b
end
end
end
end
for p,b in pairs(ebx) do
if not b.Parent then
ebx[p]=nil
end
end
task.wait(0.2)
end
end)
end
local view="home"
local function gcol(col)
for _,part in ipairs(gps) do
Tw:Create(part,TI(0.15),{ BackgroundColor3=col }):Play()
end
Tw:Create(rst,TI(0.15),{ Color=col }):Play()
end
local function svw(v)
view=v
local ch=v=="cheats"
local st=v=="settings"
row.Visible=ch
row2.Visible=ch
row3.Visible=ch
pill.Visible=st
home.Visible=not ch and not st
if ch then
r1c.Scale=0.92
tRow=anim(tRow,r1c,0.2,E.Back,D.Out,{ Scale=1 })
r2c.Scale=0.92
tRow2=anim(tRow2,r2c,0.2,E.Back,D.Out,{ Scale=1 })
r3c.Scale=0.92
tRow3=anim(tRow3,r3c,0.2,E.Back,D.Out,{ Scale=1 })
elseif st then
psc.Scale=0.92
tPill=anim(tPill,psc,0.2,E.Back,D.Out,{ Scale=1 })
else
hsc.Scale=0.92
tHome=anim(tHome,hsc,0.22,E.Back,D.Out,{ Scale=1 })
end
Tw:Create(ctb,TI(0.18),{ BackgroundColor3=ch and RGB(34,46,72) or C.surf,TextColor3=ch and C.accent or C.text }):Play()
Tw:Create(cts,TI(0.18),{ Color=ch and C.accent or C.border }):Play()
gcol(st and C.accent or C.muted)
end
local function slg(l)
LANG=l
local en=l=="en"
blb.Text=tr("menu")
ctb.Text=tr("cheats")
flb.Text=tr("fly")
nlb.Text=tr("noclip")
elb.Text=tr("esp")
status.Text=flying and tr("on") or tr("off")
nst.Text=noclip and tr("on") or tr("off")
est.Text=esp and tr("on") or tr("off")
msl.Text=tr("msg")
lnk.Text=URL
enBtn.TextColor3=en and C.text or C.muted
ruBtn.TextColor3=en and C.muted or C.text
tThumb=anim(tThumb,thumb,0.22,E.Back,D.Out,{
Position=en and U2(0,4,0,4) or U2(0.5,0,0,4),})
end
ctb.Activated:Connect(function()
svw(view=="cheats" and "home" or "cheats")
end)
gbt.Activated:Connect(function()
gsc.Scale=0.85
tGear=anim(tGear,gsc,0.22,E.Back,D.Out,{ Scale=1 })
svw(view=="settings" and "home" or "settings")
end)
lnk.Activated:Connect(function()
local ok=false
pcall(function()
local f=setclipboard or set_clipboard or toclipboard or (syn and syn.write_clipboard)
if f then
f(URL)
ok=true
end
end)
if ok then
lnk.Text=tr("copied")
task.delay(1.8,function()
if lnk and lnk.Parent then
lnk.Text=URL
end
end)
end
end)
enBtn.Activated:Connect(function()
slg("en")
end)
ruBtn.Activated:Connect(function()
slg("ru")
end)
local ti=TI(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
local function upd(kn,sw2,str,st,on)
Tw:Create(kn,ti,{ Position=UO(on and 28 or 4,4) }):Play()
Tw:Create(sw2,ti,{ BackgroundColor3=on and C.accent or C.off }):Play()
Tw:Create(str,ti,{ Color=on and C.accent or C.border,Transparency=on and 0.25 or 0 }):Play()
st.Text=on and tr("on") or tr("off")
st.TextColor3=on and C.accent or C.muted
end
local function u1()
upd(knob,sw,r1s,status,flying)
end
row.Activated:Connect(function()
sfy(not flying)
u1()
end)
local function u2()
upd(nkb,nsw,r2s,nst,noclip)
end
row2.Activated:Connect(function()
setnc(not noclip)
u2()
end)
local function u3()
upd(ekb,esw,r3s,est,esp)
end
row3.Activated:Connect(function()
setsp(not esp)
u3()
end)
local function clb(x,y)
local v=vp()
return math.clamp(x,0,math.max(0,v.X-BW*scale)),math.clamp(y,0,math.max(0,v.Y-BH*scale))
end
local function asc()
scale=csc()
btnScale.Scale=scale
pScale.Scale=scale
local p=btn.Position
local nx,ny=clb(p.X.Offset,p.Y.Offset)
btn.Position=UO(math.floor(nx),math.floor(ny))
pcall(fit)
end
asc()
do
local x,y=clb(24*scale,150*scale)
btn.Position=UO(math.floor(x),math.floor(y))
end
local cam=workspace.CurrentCamera
if cam then
cam:GetPropertyChangedSignal("ViewportSize"):Connect(asc)
end
pcall(function()
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(asc)
end)
_G.__CMCleanup=function()
flying=false
spf()
noclip=false
snc()
if esp then
sesp()
end
pcall(sbr,false)
if gui and gui.Parent then
gui:Destroy()
end
end
u1()
print("[Cosmo Client] loaded")
