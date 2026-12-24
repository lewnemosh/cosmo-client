local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local Run=game:GetService("RunService")
local Tw=game:GetService("TweenService")
local CG=game:GetService("CoreGui")
local LT=game:GetService("Lighting")
local LP=Players.LocalPlayer
local U2,UO=UDim2.new,UDim2.fromOffset
local RGB=Color3.fromRGB
local V2,V3=Vector2.new,Vector3.new
local UP=V3(0,1,0)
local M,T,Z=math,task,Vector3.zero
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
top=RGB(26,26,26),deep=RGB(22,22,22),surf=RGB(30,30,30),ctrl=RGB(32,32,32),border=RGB(58,58,58),text=RGB(244,244,244),muted=RGB(142,142,142),accent=RGB(69,137,255),off=RGB(72,72,72),sel=RGB(34,46,72),}
local THU={ key="black",dots={} }
local AU={ on=false,open=false,kind="cubes",col="black",parts={},lights={},cfg={},dots={},tbs={} }
local JC={ on=false,open=false,col="black",rings={},dots={} }
local HD={ on=false,pon=false,acc=0,frames=0,pacc=0,w=104,h=44 }
local UF={ lg=false,afk=false,save={} }
local BTN={ lock=false,tap=-1,gen=0 }
local function thmix(a,b,t)
return RGB(M.floor(a.R*255*(1-t)+b.R*255*t+0.5),M.floor(a.G*255*(1-t)+b.G*255*t+0.5),M.floor(a.B*255*(1-t)+b.B*255*t+0.5))
end
local function thsw(a)
local b={ deep=RGB(21,21,21),top=RGB(25,25,25),surf=RGB(29,29,29),ctrl=RGB(33,33,33),border=RGB(66,66,66),off=RGB(78,78,78),sel=RGB(34,36,42),muted=RGB(148,148,148) }
local t={ deep=0.10,top=0.12,surf=0.14,ctrl=0.16,border=0.35,off=0.25,sel=0.32,muted=0.18 }
local c={ text=RGB(246,246,246),accent=a }
for k,v in pairs(b) do
c[k]=thmix(v,a,t[k])
end
return c
end
local THP={
black={ dot=RGB(15,15,18),chk=RGB(255,255,255),ring=RGB(205,205,210),c={ top=RGB(26,26,26),deep=RGB(22,22,22),surf=RGB(30,30,30),ctrl=RGB(32,32,32),border=RGB(58,58,58),text=RGB(244,244,244),muted=RGB(142,142,142),accent=RGB(69,137,255),off=RGB(72,72,72),sel=RGB(34,46,72) } },
red={ dot=RGB(255,72,72),chk=RGB(255,255,255),ring=RGB(255,185,185),c=thsw(RGB(255,72,72)) },
orange={ dot=RGB(255,148,48),chk=RGB(35,22,8),ring=RGB(255,210,165),c=thsw(RGB(255,148,48)) },
yellow={ dot=RGB(255,214,74),chk=RGB(38,30,5),ring=RGB(255,235,165),c=thsw(RGB(255,214,74)) },
green={ dot=RGB(82,214,120),chk=RGB(8,32,17),ring=RGB(180,245,200),c=thsw(RGB(82,214,120)) },
cyan={ dot=RGB(82,205,235),chk=RGB(6,30,38),ring=RGB(180,235,250),c=thsw(RGB(82,205,235)) },
blue={ dot=RGB(82,142,255),chk=RGB(255,255,255),ring=RGB(180,205,255),c=thsw(RGB(82,142,255)) },
purple={ dot=RGB(168,112,255),chk=RGB(255,255,255),ring=RGB(220,195,255),c=thsw(RGB(168,112,255)) },
white={ dot=RGB(244,244,247),chk=RGB(24,24,28),ring=RGB(190,190,198),c=thsw(RGB(238,238,242)) },
}
local FT=Enum.Font.Gotham
local FM=Enum.Font.GothamMedium
local FB=Enum.Font.GothamBold
local LANG="en"
local STR={
menu={ en="menu",ru="меню" },fly={ en="Fly",ru="Полёт" },on={ en="enabled",ru="включено" },off={ en="disabled",ru="выключено" },cheats={ en="Cheats",ru="Читы" },msg={ en="Thanks for using Cosmo Client♥️♥️♥️\nIf you liked it, join our Discord server:",ru="Спасибо, что используете Cosmo Client♥️♥️♥️\nЕсли понравилось, заходите в наш ДС сервер:" },copied={ en="Link copied!",ru="Ссылка скопирована!" },thm={ en="Theme",ru="Тема" },visuals={ en="Visuals",ru="Визуалы" },aura={ en="Aura",ru="Аура" },clr={ en="Color",ru="Цвет" },atp={ en="Type",ru="Тип" },cubes={ en="Cubes",ru="Кубики" },ring={ en="Ring",ru="Круг" },wings={ en="Wings",ru="Крылья" },scan={ en="Scanner",ru="Сканер" },hud={ en="HUD",ru="HUD" },fps={ en="FPS",ru="ФПС" },png={ en="Ping",ru="Пинг" },ping={ en="PING",ru="ПИНГ" },util={ en="Utility",ru="Утилиты" },lowg={ en="Low Graphics",ru="Низкая графика" },afk={ en="Anti-AFK",ru="Анти-АФК" },hdh={ en="Drag to move, double-tap to lock",ru="Перетащи, двойное нажатие — закрепить" },hdk={ en="Position locked, double-tap to unlock",ru="Позиция закреплена, двойное нажатие — открепить" },jmp={ en="Jump Circle",ru="Круг прыжка" },ncp={ en="Noclip",ru="Ноклип" },esp={ en="ESP",ru="ESP" },speed={ en="Speed",ru="Скорость" },inf={ en="Infinite Jump",ru="Беск. прыжок" },shp={ en="Show HP",ru="Показывать ХП" },sds={ en="Show distance",ru="Показывать дистанцию" },snm={ en="Show nickname",ru="Показывать ник" },trc={ en="Tracers",ru="Трейсеры" },hp={ en="HP",ru="ХП" },mtr={ en="m",ru="м" },}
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
if h and tpr(h) then
atd=true
end
end
end)
end
if not atd and tpr(CG) then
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
local scl=1
local function csc()
local v=vp()
return M.clamp(M.min(v.X/1280,v.Y/640),0.85,2.2)
end
local BW,BH=108,50
local btn=mk("TextButton",{
AnchorPoint=V2(0,0),Size=UO(BW,BH),Position=UO(24,150),BackgroundColor3=C.surf,BorderSizePixel=0,Text="",ZIndex=5,},gui)
corner(btn,15)
BTN.s=stroke(btn,C.border)
local bsc=mk("UIScale",{ Scale=1 },btn)
corner(mk("Frame",{
AnchorPoint=V2(0,0.5),Position=U2(0,15,0.5,0),Size=UO(8,8),BackgroundColor3=C.accent,BorderSizePixel=0,},btn),4)
local blb=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(31,0),Size=U2(1,-31,1,0),Font=FB,TextSize=18,TextColor3=C.text,TextXAlignment=TX.Left,Text="menu",},btn)
local ovl=mk("Frame",{
Size=U2(1,0,1,0),BackgroundColor3=RGB(0,0,0),BackgroundTransparency=0.35,BorderSizePixel=0,Active=true,Visible=false,ZIndex=3,},gui)
local blr=nil
local function sbr(on)
if on then
if not blr or not blr.Parent then
blr=mk("BlurEffect",{ Size=16 },LT)
end
else
if blr then
blr:Destroy()
blr=nil
end
end
end
local pnl=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Size=UO(320,164),Position=UO(360,240),BackgroundColor3=C.top,BorderSizePixel=0,Visible=false,Active=true,ZIndex=4,},gui)
corner(pnl,16)
stroke(pnl,C.border)
local psl=mk("UIScale",{ Scale=1 },pnl)
local sd=mk("Frame",{ Size=U2(0.21,0,1,0),BackgroundTransparency=1 },pnl)
mk("Frame",{
Position=U2(0.21,0,0,0),Size=U2(0,1,1,0),BackgroundColor3=C.border,BackgroundTransparency=0.35,BorderSizePixel=0,},pnl)
local mn=mk("Frame",{
Position=U2(0.21,0,0,0),Size=U2(0.79,0,1,0),BackgroundTransparency=1,},pnl)
local sr=mk("ScrollingFrame",{
Position=UO(0,80),Size=U2(1,0,1,-92),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=U2(0,0,0,580),ScrollBarThickness=4,ScrollBarImageColor3=C.accent,ClipsDescendants=true,Visible=false,},mn)
AU.vsr=mk("ScrollingFrame",{
Position=UO(0,80),Size=U2(1,0,1,-92),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=U2(0,0,0,116),ScrollBarThickness=4,ScrollBarImageColor3=C.accent,ClipsDescendants=true,Visible=false,},mn)
THU.logo=mk("TextLabel",{
BackgroundTransparency=1,Position=U2(0,14,0,14),Size=U2(1,-28,0,26),Font=FB,TextSize=22,TextScaled=true,TextColor3=C.text,TextXAlignment=TX.Left,RichText=true,Text='<font color="#4589FF">Cosmo</font> Client',},sd)
local ctb=mk("TextButton",{
Position=U2(0,12,0,56),Size=U2(1,-24,0,40),BackgroundColor3=C.surf,BorderSizePixel=0,Font=FM,TextSize=16,TextColor3=C.text,Text=tr("cheats"),},sd)
corner(ctb,12)
local cts=stroke(ctb,C.border)
AU.vtb=mk("TextButton",{
Position=U2(0,12,0,100),Size=U2(1,-24,0,40),BackgroundColor3=C.surf,BorderSizePixel=0,Font=FM,TextSize=16,TextColor3=C.text,Text=tr("visuals"),},sd)
corner(AU.vtb,12)
AU.vts=stroke(AU.vtb,C.border)
UF.tb=mk("TextButton",{
Position=U2(0,12,0,144),Size=U2(1,-24,0,40),BackgroundColor3=C.surf,BorderSizePixel=0,Font=FM,TextSize=16,TextColor3=C.text,Text=tr("util"),},sd)
corner(UF.tb,12)
UF.ts=stroke(UF.tb,C.border)
HD.tb=mk("TextButton",{
Position=U2(0,12,0,188),Size=U2(1,-24,0,40),BackgroundColor3=C.surf,BorderSizePixel=0,Font=FM,TextSize=16,TextColor3=C.text,Text=tr("hud"),},sd)
corner(HD.tb,12)
HD.ts=stroke(HD.tb,C.border)
local avf=mk("Frame",{
AnchorPoint=V2(0,1),Position=U2(0,20,1,-20),Size=UO(64,64),BackgroundColor3=C.surf,BorderSizePixel=0,},sd)
mk("UICorner",{ CornerRadius=UDim.new(1,0) },avf)
stroke(avf,C.accent,2).Transparency=0.25
mk("UICorner",{ CornerRadius=UDim.new(1,0) },mk("ImageLabel",{
Size=U2(1,0,1,0),BackgroundTransparency=1,Image="rbxthumb://type=AvatarHeadShot&id="..tostring(LP.UserId).."&w=150&h=150",},avf))
local gbt=mk("TextButton",{
AnchorPoint=V2(1,1),Position=U2(1,-10,1,-16),Size=UO(30,30),BackgroundColor3=C.ctrl,BorderSizePixel=0,Text="",},sd)
corner(gbt,10)
stroke(gbt,C.border)
local gsc=mk("UIScale",{ Scale=1 },gbt)
local gps={}
for i=0,7 do
local a=M.rad(i*45)
local tooth=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Position=U2(0.5,M.cos(a)*10,0.5,M.sin(a)*10),Size=UO(3,6),BackgroundColor3=C.muted,BorderSizePixel=0,Rotation=i*45,},gbt)
corner(tooth,1)
table.insert(gps,tooth)
end
local grg=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Position=U2(0.5,0,0.5,0),Size=UO(16,16),BackgroundTransparency=1,},gbt)
mk("UICorner",{ CornerRadius=UDim.new(1,0) },grg)
local rst=stroke(grg,C.muted,2)
local cbt=mk("TextButton",{
AnchorPoint=V2(1,0.5),Position=U2(1,-14,0,32),Size=UO(44,44),BackgroundTransparency=1,Text="×",Font=FM,TextSize=26,TextColor3=C.muted,},mn)
mk("Frame",{
Position=U2(0,24,0,64),Size=U2(1,-48,0,1),BackgroundColor3=C.border,BackgroundTransparency=0.25,BorderSizePixel=0,},mn)
local function mr(y,key,par)
local r=mk("TextButton",{
Position=U2(0,24,0,y),Size=U2(1,-48,0,104),BackgroundColor3=C.surf,BorderSizePixel=0,Text="",},par or sr)
corner(r,16)
local rs=stroke(r,C.border)
local lb=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(20,22),Size=U2(1,-160,0,28),Font=FM,TextSize=22,TextColor3=C.text,TextXAlignment=TX.Left,Text=tr(key),},r)
local sc=mk("UIScale",{ Scale=1 },r)
local stt=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(20,54),Size=U2(1,-160,0,22),Font=FT,TextSize=15,TextColor3=C.muted,TextXAlignment=TX.Left,Text=tr("off"),},r)
local s=mk("Frame",{
AnchorPoint=V2(1,0.5),Position=U2(1,-22,0.5,0),Size=UO(60,36),BackgroundColor3=C.off,BorderSizePixel=0,},r)
corner(s,18)
local k=mk("Frame",{
Position=UO(4,4),Size=UO(28,28),BackgroundColor3=C.text,BorderSizePixel=0,},s)
corner(k,14)
return r,rs,lb,sc,stt,s,k
end
local row,r1s,flb,r1c,sts,sw,knob=mr(4,"fly")
local row2,r2s,nlb,r2c,nst,nsw,nkb=mr(120,"noclip")
local row3,r3s,elb,r3c,est,esw,ekb=mr(236,"esp")
local row4,r4s,wlb,r4c,wst,wsw,wkb=mr(352,"speed")
local row5,r5s,ijb,r5c,ijst,ijsw,ijkb=mr(468,"inf")
AU.r,AU.rs,AU.lb,AU.sc,AU.st,AU.sw,AU.kn=mr(4,"aura",AU.vsr)
JC.r,JC.rs,JC.lb,JC.sc,JC.st,JC.sw,JC.kn=mr(116,"jmp",AU.vsr)
HD.vr=mk("Frame",{
Position=UO(0,80),Size=U2(1,0,1,-92),BackgroundTransparency=1,Visible=false,},mn)
HD.r,HD.rs,HD.lb,HD.sc,HD.st,HD.sw,HD.kn=mr(4,"fps",HD.vr)
HD.pr,HD.prs,HD.plb,HD.prc,HD.prst,HD.prsw,HD.prkn=mr(116,"png",HD.vr)
HD.hint=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(20,228),Size=U2(1,-64,0,44),Font=FT,TextSize=13,TextColor3=C.muted,TextXAlignment=TX.Left,TextWrapped=true,Text=tr("hdh"),},HD.vr)
UF.vr=mk("Frame",{
Position=UO(0,80),Size=U2(1,0,1,-92),BackgroundTransparency=1,Visible=false,},mn)
UF.lr,UF.lrs,UF.llb,UF.lsc,UF.lst,UF.lsw,UF.lkn=mr(4,"lowg",UF.vr)
UF.ar,UF.ars,UF.alb,UF.arc,UF.ast,UF.asw,UF.akn=mr(116,"afk",UF.vr)
HD.fw=mk("TextButton",{
Name="CMFpsWindow",AnchorPoint=V2(0,0),Position=UO(24,24),Size=UO(104,44),BackgroundColor3=C.deep,BackgroundTransparency=0.35,BorderSizePixel=0,Text="",AutoButtonColor=false,Visible=false,ZIndex=6,},gui)
corner(HD.fw,12)
HD.fs=stroke(HD.fw,C.border)
HD.fw:SetAttribute("CMLocked",false)
HD.fsc=mk("UIScale",{ Scale=1 },HD.fw)
HD.val=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(12,4),Size=UO(46,36),Font=FB,TextSize=20,TextColor3=C.text,TextXAlignment=TX.Left,Text="0",},HD.fw)
HD.unit=mk("TextLabel",{
BackgroundTransparency=1,AnchorPoint=V2(1,0),Position=U2(1,-10,0,4),Size=UO(34,36),Font=FM,TextSize=12,TextColor3=C.accent,TextXAlignment=TX.Right,Text=tr("fps"),},HD.fw)
HD.pw=mk("TextButton",{
Name="CMPingWindow",AnchorPoint=V2(0,0),Position=UO(24,76),Size=UO(104,44),BackgroundColor3=C.deep,BackgroundTransparency=0.35,BorderSizePixel=0,Text="",AutoButtonColor=false,Visible=false,ZIndex=6,},gui)
corner(HD.pw,12)
HD.pws=stroke(HD.pw,C.border)
HD.pw:SetAttribute("CMLocked",false)
HD.pwsc=mk("UIScale",{ Scale=1 },HD.pw)
HD.pval=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(12,4),Size=UO(46,36),Font=FB,TextSize=20,TextColor3=C.text,TextXAlignment=TX.Left,Text="0",},HD.pw)
HD.punit=mk("TextLabel",{
BackgroundTransparency=1,AnchorPoint=V2(1,0),Position=U2(1,-10,0,4),Size=UO(34,36),Font=FM,TextSize=12,TextColor3=C.accent,TextXAlignment=TX.Right,Text=tr("ping"),},HD.pw)
HD.hup=function()
HD.hint.Text=tr(((HD.fst and HD.fst.lock) or (HD.pst and HD.pst.lock)) and "hdk" or "hdh")
end
HD.ping=function()
local ok,p=pcall(function()
if LP.GetNetworkPing then
return LP:GetNetworkPing()*1000
end
end)
if ok and type(p)=="number" and p>=0 then
return M.floor(p+0.5)
end
ok,p=pcall(function()
local st=game:GetService("Stats")
return st.Network.ServerStatsItem["Data Ping"]:GetValue()
end)
if ok and type(p)=="number" then
return M.floor(p+0.5)
end
return 0
end
HD.tick=function(dt)
if not HD.on and not HD.pon then
return
end
if dt and dt>0 then
if HD.on then
HD.acc=HD.acc+dt
HD.frames=HD.frames+1
end
if HD.pon then
HD.pacc=HD.pacc+dt
end
end
if HD.on and HD.acc>=0.25 then
HD.val.Text=tostring(M.floor(HD.frames/HD.acc+0.5))
HD.acc,HD.frames=0,0
end
if HD.pon and HD.pacc>=0.25 then
HD.pacc=0
HD.pval.Text=tostring(HD.ping())
end
end
HD.sync=function()
if HD.on or HD.pon then
if not HD.conn then
HD.conn=Run.RenderStepped:Connect(HD.tick)
end
else
if HD.conn then
HD.conn:Disconnect()
HD.conn=nil
end
end
end
HD.set=function(v)
HD.on=v
HD.fw.Visible=v
if HD.fst then
HD.fst.tap=-1
HD.fst.act=nil
end
if v then
HD.acc,HD.frames=0,0
HD.val.Text="0"
end
HD.sync()
HD.hup()
end
HD.pset=function(v)
HD.pon=v
HD.pw.Visible=v
if HD.pst then
HD.pst.tap=-1
HD.pst.act=nil
end
if v then
HD.pacc=0
HD.pval.Text="0"
end
HD.sync()
HD.hup()
end
HD.bind=function(win,fs)
local st={ lock=false,moved=false,act=nil,mvd=false,tap=-1 }
win:SetAttribute("CMLocked",false)
win.InputBegan:Connect(function(input)
if input.UserInputType~=UT.MouseButton1 and input.UserInputType~=UT.Touch then
return
end
if st.act then
return
end
st.act=input
st.mvd=false
st.sx,st.sy=input.Position.X,input.Position.Y
st.px,st.py=win.Position.X.Offset,win.Position.Y.Offset
local a=win.AbsoluteSize
st.dw,st.dh=a.X,a.Y
input.Changed:Connect(function()
if input.UserInputState~=Enum.UserInputState.End or st.act~=input then
return
end
st.act=nil
if st.mvd then
st.tap=-1
return
end
local now=os.clock()
if st.tap>=0 and now-st.tap<=0.4 then
st.tap=-1
st.lock=not st.lock
fs.Color=st.lock and C.accent or C.border
fs.Thickness=st.lock and 2 or 1
win:SetAttribute("CMLocked",st.lock)
HD.hup()
else
st.tap=now
end
end)
end)
UIS.InputChanged:Connect(function(input)
if not st.act or st.lock then
return
end
if st.act.UserInputType==UT.Touch then
if input~=st.act then
return
end
elseif input.UserInputType~=UT.MouseMovement then
return
end
local dx=input.Position.X-st.sx
local dy=input.Position.Y-st.sy
if not st.mvd and M.sqrt(dx*dx+dy*dy)>M.max(6,6*scl) then
st.mvd=true
end
if not st.mvd then
return
end
st.moved=true
local v=vp()
win.Position=UO(
M.clamp(st.px+dx,0,M.max(0,v.X-st.dw)),
M.clamp(st.py+dy,0,M.max(0,v.Y-st.dh))
)
end)
return st
end
HD.fst=HD.bind(HD.fw,HD.fs)
HD.pst=HD.bind(HD.pw,HD.pws)
HD.hup()
local eOpen,sOpen=false,false
local eo={ hp=true,ds=true,nm=true,tr=true,trc={} }
local spd=false
local spdBase,spdVal,spdSet=16,32,false
local function sgear(parent)
local b=mk("TextButton",{
AnchorPoint=V2(1,0.5),Size=UO(30,30),BackgroundColor3=C.ctrl,BorderSizePixel=0,Text="",},parent)
corner(b,10)
local bs=stroke(b,C.border)
local ts={}
for i=0,7 do
local a=M.rad(i*45)
local t=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Position=U2(0.5,M.cos(a)*9,0.5,M.sin(a)*9),Size=UO(3,6),BackgroundColor3=C.muted,BorderSizePixel=0,Rotation=i*45,},b)
corner(t,1)
ts[#ts+1]=t
end
local rg=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Position=U2(0.5,0,0.5,0),Size=UO(14,14),BackgroundTransparency=1,},b)
corner(rg,7)
local rs=stroke(rg,C.muted,2)
return b,bs,ts,rs
end
local GE={ fbase=55,fval=55,open=false }
GE.e,GE.eb,GE.et,GE.er=sgear(sr)
GE.s,GE.sb,GE.st,GE.sr=sgear(sr)
GE.f,GE.fb,GE.ft,GE.fr=sgear(sr)
AU.ge,AU.gsb,AU.gts,AU.gsr=sgear(AU.vsr)
AU.ge.Position=U2(1,-114,0,56)
JC.ge,JC.gsb,JC.gts,JC.gsr=sgear(AU.vsr)
JC.ge.Position=U2(1,-114,0,168)
local function gset(on,bs,ts,rs)
bs.Color=on and C.accent or C.border
rs.Color=on and C.accent or C.muted
for _,t in ipairs(ts) do
t.BackgroundColor3=on and C.accent or C.muted
end
end
AU.ge.Activated:Connect(function()
AU.open=not AU.open
gset(AU.open,AU.gsb,AU.gts,AU.gsr)
AU.lay()
end)
JC.ge.Activated:Connect(function()
JC.open=not JC.open
gset(JC.open,JC.gsb,JC.gts,JC.gsr)
AU.lay()
end)
AU.cinit=function()
AU.cm=mk("Frame",{
Position=U2(0,24,0,114),Size=U2(1,-48,0,176),BackgroundColor3=C.deep,BorderSizePixel=0,Visible=false,},AU.vsr)
corner(AU.cm,16)
stroke(AU.cm,C.border)
AU.tl=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(20,10),Size=U2(1,-40,0,20),Font=FM,TextSize=15,TextColor3=C.text,TextXAlignment=TX.Left,Text=tr("atp"),},AU.cm)
local trw=mk("Frame",{
AnchorPoint=V2(0.5,0),Position=U2(0.5,0,0,36),Size=U2(1,-20,0,40),BackgroundTransparency=1,},AU.cm)
mk("UISizeConstraint",{ MaxSize=V2(350,40) },trw)
for i,k in ipairs({"cubes","ring","wings","scan"}) do
local key=k
local on=key=="cubes"
local cell=mk("TextButton",{
BackgroundColor3=on and C.sel or C.surf,BorderSizePixel=0,Position=U2((i-1)/4,(i-1)*2,0,0),Size=U2(1/4,-4,1,0),Text="",AutoButtonColor=false,},trw)
corner(cell,12)
local ts=stroke(cell,on and C.accent or C.border)
local lb=mk("TextLabel",{
BackgroundTransparency=1,Size=U2(1,0,1,0),Font=FM,TextSize=15,TextColor3=on and C.accent or C.muted,Text=tr(key),},cell)
table.insert(AU.tbs,{ k=key,b=cell,s=ts,l=lb })
if key=="cubes" then
AU.cub=lb
elseif key=="ring" then
AU.rng=lb
elseif key=="wings" then
AU.wng=lb
else
AU.scn=lb
end
cell.Activated:Connect(function()
AU.skind(key)
end)
end
AU.cl=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(20,88),Size=U2(1,-40,0,20),Font=FM,TextSize=15,TextColor3=C.text,TextXAlignment=TX.Left,Text=tr("clr"),},AU.cm)
local cr=mk("Frame",{
AnchorPoint=V2(0.5,0),Position=U2(0.5,0,0,114),Size=U2(1,-20,0,48),BackgroundTransparency=1,},AU.cm)
mk("UISizeConstraint",{ MaxSize=V2(350,48) },cr)
for i,k in ipairs({"red","orange","yellow","green","cyan","blue","purple","white","black"}) do
local key=k
local p=THP[key]
local cell=mk("TextButton",{
BackgroundTransparency=1,Position=U2((i-1)/9,0,0,0),Size=U2(1/9,0,1,0),Text="",AutoButtonColor=false,},cr)
local on=key=="black"
local dot=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Position=U2(0.5,0,0.5,0),Size=UO(on and 29 or 26,on and 29 or 26),BackgroundColor3=p.dot,BorderSizePixel=0,BackgroundTransparency=on and 0 or 0.12,},cell)
dot:SetAttribute("CMDot",true)
corner(dot,13)
local ds=stroke(dot,on and RGB(255,255,255) or p.ring,on and 2.5 or 1.5)
ds:SetAttribute("CMDot",true)
ds.Transparency=on and 0 or 0.5
local ck=mk("TextLabel",{
BackgroundTransparency=1,Size=U2(1,0,1,0),Font=FB,TextSize=15,TextColor3=p.chk,Text="✓",Visible=on,},dot)
ck:SetAttribute("CMDot",true)
table.insert(AU.dots,{ k=key,f=dot,s=ds,ck=ck,r=p.ring })
cell.Activated:Connect(function()
AU.pick(key)
end)
end
end
AU.cinit()
JC.cinit=function()
JC.cm=mk("Frame",{
Position=U2(0,24,0,226),Size=U2(1,-48,0,88),BackgroundColor3=C.deep,BorderSizePixel=0,Visible=false,},AU.vsr)
corner(JC.cm,16)
stroke(JC.cm,C.border)
JC.cl=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(20,10),Size=U2(1,-40,0,20),Font=FM,TextSize=15,TextColor3=C.text,TextXAlignment=TX.Left,Text=tr("clr"),},JC.cm)
local jcr=mk("Frame",{
AnchorPoint=V2(0.5,0),Position=U2(0.5,0,0,38),Size=U2(1,-20,0,48),BackgroundTransparency=1,},JC.cm)
mk("UISizeConstraint",{ MaxSize=V2(350,48) },jcr)
for i,k in ipairs({"red","orange","yellow","green","cyan","blue","purple","white","black"}) do
local key=k
local p=THP[key]
local cell=mk("TextButton",{
BackgroundTransparency=1,Position=U2((i-1)/9,0,0,0),Size=U2(1/9,0,1,0),Text="",AutoButtonColor=false,},jcr)
local on=key==JC.col
local dot=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Position=U2(0.5,0,0.5,0),Size=UO(on and 29 or 26,on and 29 or 26),BackgroundColor3=p.dot,BorderSizePixel=0,BackgroundTransparency=on and 0 or 0.12,},cell)
dot:SetAttribute("CMDot",true)
corner(dot,13)
local ds=stroke(dot,on and RGB(255,255,255) or p.ring,on and 2.5 or 1.5)
ds:SetAttribute("CMDot",true)
ds.Transparency=on and 0 or 0.5
local ck=mk("TextLabel",{
BackgroundTransparency=1,Size=U2(1,0,1,0),Font=FB,TextSize=15,TextColor3=p.chk,Text="✓",Visible=on,},dot)
ck:SetAttribute("CMDot",true)
table.insert(JC.dots,{ k=key,f=dot,s=ds,ck=ck,r=p.ring })
cell.Activated:Connect(function()
JC.pick(key)
end)
end
end
JC.cinit()
AU.lay=function()
local y=116
if AU.open then
AU.cm.Visible=true
AU.cm.Position=U2(0,24,0,114)
y=302
else
AU.cm.Visible=false
end
JC.r.Position=U2(0,24,0,y)
JC.ge.Position=U2(1,-114,0,y+52)
y=y+104
if JC.open then
y=y+12
JC.cm.Position=U2(0,24,0,y)
JC.cm.Visible=true
y=y+88
else
JC.cm.Visible=false
end
AU.vsr.CanvasSize=U2(0,0,0,y+12)
end
AU.lay()
local em=mk("Frame",{
Position=U2(0,24,0,0),Size=U2(1,-48,0,148),BackgroundColor3=C.deep,BorderSizePixel=0,Visible=false,},sr)
corner(em,16)
stroke(em,C.border)
local function mkchk(par,y,k,key)
local b=mk("TextButton",{
BackgroundTransparency=1,Position=UO(14,y),Size=U2(1,-28,0,30),Text="",},par)
local bx=mk("Frame",{
Position=UO(0,5),Size=UO(20,20),BackgroundColor3=C.off,BorderSizePixel=0,},b)
corner(bx,5)
local bs=stroke(bx,C.border)
local ck=mk("TextLabel",{
BackgroundTransparency=1,Size=U2(1,0,1,0),Font=FB,TextSize=16,TextColor3=C.text,Text="✓",},bx)
local lb=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(32,0),Size=U2(1,-32,0,30),Font=FM,TextSize=15,TextColor3=C.text,TextXAlignment=TX.Left,Text=tr(k),},b)
local function up()
local on=eo[key]
ck.Visible=on
bx.BackgroundColor3=on and C.accent or C.off
bs.Color=on and C.accent or C.border
end
b.Activated:Connect(function()
eo[key]=not eo[key]
up()
if key=="tr" and eo.trset then
eo.trset(eo[key])
end
end)
up()
return lb
end
local ecl={}
ecl.hp=mkchk(em,8,"shp","hp")
ecl.ds=mkchk(em,42,"sds","ds")
ecl.nm=mkchk(em,76,"snm","nm")
ecl.tr=mkchk(em,110,"trc","tr")
local wm=mk("Frame",{
Position=U2(0,24,0,0),Size=U2(1,-48,0,88),BackgroundColor3=C.deep,BorderSizePixel=0,Visible=false,},sr)
corner(wm,16)
stroke(wm,C.border)
ecl.slb=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(16,8),Size=U2(1,-110,0,20),Font=FM,TextSize=16,TextColor3=C.text,TextXAlignment=TX.Left,Text=tr("speed"),},wm)
local svl=mk("TextLabel",{
BackgroundTransparency=1,AnchorPoint=V2(1,0),Position=U2(1,-16,0,8),Size=UO(84,20),Font=FM,TextSize=16,TextColor3=C.accent,TextXAlignment=TX.Right,Text="32",},wm)
local trk=mk("TextButton",{
BackgroundTransparency=1,Position=UO(16,34),Size=U2(1,-32,0,28),Text="",},wm)
local trb=mk("Frame",{
AnchorPoint=V2(0,0.5),Position=U2(0,0,0.5,0),Size=U2(1,0,0,8),BackgroundColor3=C.off,BorderSizePixel=0,},trk)
corner(trb,4)
local trf=mk("Frame",{
AnchorPoint=V2(0,0.5),Position=U2(0,0,0.5,0),Size=U2(0,0,0,8),BackgroundColor3=C.accent,BorderSizePixel=0,},trk)
corner(trf,4)
local skn=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Position=U2(0,0,0.5,0),Size=UO(20,20),BackgroundColor3=C.text,BorderSizePixel=0,},trk)
corner(skn,10)
local smn=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(16,64),Size=UO(60,16),Font=FT,TextSize=12,TextColor3=C.muted,TextXAlignment=TX.Left,Text="16",},wm)
local smx=mk("TextLabel",{
BackgroundTransparency=1,AnchorPoint=V2(1,0),Position=U2(1,-16,0,64),Size=UO(60,16),Font=FT,TextSize=12,TextColor3=C.muted,TextXAlignment=TX.Right,Text="100",},wm)
local function sldUp()
local lo=spdBase
local hi=M.max(100,lo)
if spdVal<lo then spdVal=lo elseif spdVal>hi then spdVal=hi end
spdVal=M.floor(spdVal+0.5)
local f=(spdVal-lo)/M.max(hi-lo,1)
trf.Size=U2(f,0,0,8)
skn.Position=U2(f,0,0.5,0)
svl.Text=tostring(spdVal)
smn.Text=tostring(lo)
smx.Text=tostring(hi)
end
local function sldSet(x)
local ax=trk.AbsolutePosition.X
local aw=trk.AbsoluteSize.X
local a=M.clamp((x-ax)/M.max(aw,1),0,1)
local lo=spdBase
local hi=M.max(100,lo)
spdVal=M.floor(lo+(hi-lo)*a+0.5)
spdSet=true
sldUp()
if spd then
local ch=LP.Character
local h=ch and ch:FindFirstChildOfClass("Humanoid")
if h then
h.WalkSpeed=spdVal
end
end
end
ecl.drag=nil
trk.InputBegan:Connect(function(inp)
if inp.UserInputType==UT.MouseButton1 or inp.UserInputType==UT.Touch then
ecl.drag=inp
sr.ScrollingEnabled=false
sldSet(inp.Position.X)
end
end)
GE.fm=mk("Frame",{
Position=U2(0,24,0,0),Size=U2(1,-48,0,88),BackgroundColor3=C.deep,BorderSizePixel=0,Visible=false,},sr)
corner(GE.fm,16)
stroke(GE.fm,C.border)
GE.flb=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(16,8),Size=U2(1,-110,0,20),Font=FM,TextSize=16,TextColor3=C.text,TextXAlignment=TX.Left,Text=tr("speed"),},GE.fm)
GE.fsv=mk("TextLabel",{
BackgroundTransparency=1,AnchorPoint=V2(1,0),Position=U2(1,-16,0,8),Size=UO(84,20),Font=FM,TextSize=16,TextColor3=C.accent,TextXAlignment=TX.Right,Text="55",},GE.fm)
GE.ftrk=mk("TextButton",{
BackgroundTransparency=1,Position=UO(16,34),Size=U2(1,-32,0,28),Text="",},GE.fm)
GE.ftrb=mk("Frame",{
AnchorPoint=V2(0,0.5),Position=U2(0,0,0.5,0),Size=U2(1,0,0,8),BackgroundColor3=C.off,BorderSizePixel=0,},GE.ftrk)
corner(GE.ftrb,4)
GE.ftrf=mk("Frame",{
AnchorPoint=V2(0,0.5),Position=U2(0,0,0.5,0),Size=U2(0,0,0,8),BackgroundColor3=C.accent,BorderSizePixel=0,},GE.ftrk)
corner(GE.ftrf,4)
GE.fskn=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Position=U2(0,0,0.5,0),Size=UO(20,20),BackgroundColor3=C.text,BorderSizePixel=0,},GE.ftrk)
corner(GE.fskn,10)
GE.fmn=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(16,64),Size=UO(60,16),Font=FT,TextSize=12,TextColor3=C.muted,TextXAlignment=TX.Left,Text="55",},GE.fm)
GE.fmx=mk("TextLabel",{
BackgroundTransparency=1,AnchorPoint=V2(1,0),Position=U2(1,-16,0,64),Size=UO(60,16),Font=FT,TextSize=12,TextColor3=C.muted,TextXAlignment=TX.Right,Text="100",},GE.fm)
GE.fldUp=function()
local lo,hi=GE.fbase,100
if GE.fval<lo then
GE.fval=lo
elseif GE.fval>hi then
GE.fval=hi
end
GE.fval=M.floor(GE.fval+0.5)
local f=(GE.fval-lo)/M.max(hi-lo,1)
GE.ftrf.Size=U2(f,0,0,8)
GE.fskn.Position=U2(f,0,0.5,0)
GE.fsv.Text=tostring(GE.fval)
GE.fmn.Text=tostring(lo)
GE.fmx.Text=tostring(hi)
end
GE.fldSet=function(x)
local ax=GE.ftrk.AbsolutePosition.X
local aw=GE.ftrk.AbsoluteSize.X
local a=M.clamp((x-ax)/M.max(aw,1),0,1)
GE.fval=M.floor(GE.fbase+(100-GE.fbase)*a+0.5)
GE.fldUp()
end
ecl.fdrag=nil
GE.ftrk.InputBegan:Connect(function(inp)
if inp.UserInputType==UT.MouseButton1 or inp.UserInputType==UT.Touch then
ecl.fdrag=inp
sr.ScrollingEnabled=false
GE.fldSet(inp.Position.X)
end
end)
UIS.InputChanged:Connect(function(inp)
if ecl.drag and inp==ecl.drag then
sldSet(inp.Position.X)
end
if ecl.fdrag and inp==ecl.fdrag then
GE.fldSet(inp.Position.X)
end
end)
UIS.InputEnded:Connect(function(inp)
if inp==ecl.drag then
ecl.drag=nil
sr.ScrollingEnabled=true
elseif inp==ecl.fdrag then
ecl.fdrag=nil
sr.ScrollingEnabled=true
end
end)
local function lay()
local y=4
row.Position=U2(0,24,0,y)
GE.f.Position=U2(1,-114,0,y+52)
y+=104
if GE.open then
y+=6
GE.fm.Position=U2(0,24,0,y)
GE.fm.Visible=true
y+=88
else
GE.fm.Visible=false
end
y+=12
row2.Position=U2(0,24,0,y)
y+=116
row3.Position=U2(0,24,0,y)
GE.e.Position=U2(1,-114,0,y+52)
y+=104
if eOpen then
y+=6
em.Position=U2(0,24,0,y)
em.Visible=true
y+=148
else
em.Visible=false
end
y+=12
row4.Position=U2(0,24,0,y)
GE.s.Position=U2(1,-114,0,y+52)
y+=104
if sOpen then
y+=6
wm.Position=U2(0,24,0,y)
wm.Visible=true
y+=88
else
wm.Visible=false
end
y+=12
row5.Position=U2(0,24,0,y)
sr.CanvasSize=U2(0,0,0,y+112)
end
GE.f.Activated:Connect(function()
GE.open=not GE.open
gset(GE.open,GE.fb,GE.ft,GE.fr)
lay()
end)
GE.e.Activated:Connect(function()
eOpen=not eOpen
gset(eOpen,GE.eb,GE.et,GE.er)
lay()
end)
GE.s.Activated:Connect(function()
sOpen=not sOpen
gset(sOpen,GE.sb,GE.st,GE.sr)
if sOpen and not spd then
local ch=LP.Character
local h=ch and ch:FindFirstChildOfClass("Humanoid")
if h then
spdBase=h.WalkSpeed
end
if not spdSet then
spdVal=M.min(100,spdBase*2)
end
sldUp()
end
lay()
end)
sldUp()
GE.fldUp()
lay()
local pl=mk("Frame",{
Position=U2(0,24,0,104),Size=U2(1,-48,0,64),BackgroundColor3=C.deep,BorderSizePixel=0,Visible=false,},mn)
corner(pl,32)
stroke(pl,C.border)
local psc=mk("UIScale",{ Scale=1 },pl)
local thb=mk("Frame",{
Position=U2(0,4,0,4),Size=U2(0.5,-4,1,-8),BackgroundColor3=C.accent,BorderSizePixel=0,ZIndex=1,},pl)
corner(thb,28)
local ebn=mk("TextButton",{
Size=U2(0.5,0,1,0),BackgroundTransparency=1,Text="English",Font=FM,TextSize=18,TextColor3=C.text,ZIndex=2,},pl)
local rbn=mk("TextButton",{
Position=U2(0.5,0,0,0),Size=U2(0.5,0,1,0),BackgroundTransparency=1,Text="Русский",Font=FM,TextSize=18,TextColor3=C.muted,ZIndex=2,},pl)
THU.init=function()
local tpl=mk("Frame",{
Position=U2(0,24,0,180),Size=U2(1,-48,0,112),BackgroundColor3=C.deep,BorderSizePixel=0,Visible=false,},mn)
THU.tpl=tpl
corner(tpl,32)
stroke(tpl,C.border)
THU.tsc=mk("UIScale",{ Scale=0.92 },tpl)
THU.label=mk("TextLabel",{
BackgroundTransparency=1,Position=UO(20,12),Size=U2(1,-40,0,22),Font=FM,TextSize=16,TextColor3=C.text,TextXAlignment=TX.Left,Text=tr("thm"),},tpl)
local thr=mk("Frame",{
AnchorPoint=V2(0.5,0),Position=U2(0.5,0,0,44),Size=U2(1,-20,0,48),BackgroundTransparency=1,},tpl)
mk("UISizeConstraint",{ MaxSize=V2(350,48) },thr)
for i,k in ipairs({"red","orange","yellow","green","cyan","blue","purple","white","black"}) do
local key=k
local p=THP[key]
local cell=mk("TextButton",{
BackgroundTransparency=1,Position=U2((i-1)/9,0,0,0),Size=U2(1/9,0,1,0),Text="",AutoButtonColor=false,},thr)
local dot=mk("Frame",{
AnchorPoint=V2(0.5,0.5),Position=U2(0.5,0,0.5,0),Size=UO(26,26),BackgroundColor3=p.dot,BorderSizePixel=0,},cell)
dot:SetAttribute("CMDot",true)
corner(dot,13)
local ds=stroke(dot,p.ring,1.5)
ds:SetAttribute("CMDot",true)
ds.Transparency=0.5
local ck=mk("TextLabel",{
BackgroundTransparency=1,Size=U2(1,0,1,0),Font=FB,TextSize=15,TextColor3=p.chk,Text="✓",Visible=false,},dot)
ck:SetAttribute("CMDot",true)
table.insert(THU.dots,{ k=key,f=dot,s=ds,ck=ck,r=p.ring })
cell.Activated:Connect(function()
if THU.set then
THU.set(key)
end
end)
end
end
THU.init()
local hm=mk("Frame",{
Position=U2(0,24,0,84),Size=U2(1,-48,1,-104),BackgroundTransparency=1,},mn)
local hsc=mk("UIScale",{ Scale=1 },hm)
local msl=mk("TextLabel",{
BackgroundTransparency=1,AnchorPoint=V2(0.5,0.5),Position=U2(0.5,0,0.5,-26),Size=U2(1,-40,0,64),Font=FM,TextSize=18,TextColor3=C.text,TextWrapped=true,Text=tr("msg"),},hm)
local lnk=mk("TextButton",{
BackgroundTransparency=1,AnchorPoint=V2(0.5,0.5),Position=U2(0.5,0,0.5,32),Size=U2(1,-60,0,34),Font=FM,TextSize=18,TextColor3=C.accent,Text=URL,},hm)
local op=false
local E=Enum.EasingStyle
local D=Enum.EasingDirection
local TH={}
local function anim(old,obj,time,style,dir,props)
if old then
old:Cancel()
end
local t=Tw:Create(obj,TI(time,style,dir),props)
t:Play()
return t
end
THU.set=function(k)
local p=THP[k]
if not p then
return
end
local CK={"top","deep","surf","ctrl","border","text","muted","accent","off","sel"}
local old={}
for _,n in ipairs(CK) do
old[n]=C[n]
end
for _,n in ipairs(CK) do
C[n]=p.c[n]
end
if AU.recolor then
AU.recolor()
end
local function rp(o,prop)
local v=o[prop]
for _,n in ipairs(CK) do
if v==old[n] then
o[prop]=C[n]
return
end
end
end
for _,d in ipairs(gui:GetDescendants()) do
if not d:GetAttribute("CMDot") then
if d:IsA("GuiObject") then
rp(d,"BackgroundColor3")
if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
rp(d,"TextColor3")
end
elseif d:IsA("UIStroke") then
rp(d,"Color")
end
if d:IsA("ScrollingFrame") then
rp(d,"ScrollBarImageColor3")
end
end
end
local a=C.accent
THU.logo.RichText=string.format('<font color="#%02X%02X%02X">Cosmo</font> Client',M.floor(a.R*255+0.5),M.floor(a.G*255+0.5),M.floor(a.B*255+0.5))
THU.key=k
for _,d in ipairs(THU.dots) do
local on=d.k==k
d.ck.Visible=on
Tw:Create(d.f,TI(0.16,E.Back,D.Out),{ Size=UO(on and 29 or 26,on and 29 or 26),BackgroundTransparency=on and 0 or 0.12 }):Play()
Tw:Create(d.s,TI(0.16,E.Quad,D.Out),{ Color=on and RGB(255,255,255) or d.r,Thickness=on and 2.5 or 1.5,Transparency=on and 0 or 0.5 }):Play()
end
end
THU.set("black")
local function fit()
local v=vp()
local m=M.max(10,M.floor(M.min(v.X,v.Y)*0.035))
pnl.Position=UO(M.floor(v.X/2),M.floor(v.Y/2))
pnl.Size=UO(
M.max(100,(v.X-m*2)/scl),M.max(100,(v.Y-m*2)/scl)
)
end
local function setOpen(v)
op=v
if v then
pcall(fit)
pnl.Visible=true
ovl.Visible=true
btn.Visible=false
psl.Scale=scl*0.9
TH.pnl=anim(TH.pnl,psl,0.24,E.Back,D.Out,{ Scale=scl })
ovl.BackgroundTransparency=1
TH.ov=anim(TH.ov,ovl,0.24,E.Quad,D.Out,{ BackgroundTransparency=0.35 })
pcall(function()
sbr(true)
blr.Size=0
TH.bl=anim(TH.bl,blr,0.24,E.Quad,D.Out,{ Size=16 })
end)
else
TH.ov=anim(TH.ov,ovl,0.2,E.Quad,D.In,{ BackgroundTransparency=1 })
TH.pnl=anim(TH.pnl,psl,0.18,E.Quad,D.In,{ Scale=scl*0.9 })
pcall(function()
if blr then
TH.bl=anim(TH.bl,blr,0.18,E.Quad,D.In,{ Size=0 })
end
end)
T.delay(0.2,function()
if op then
return
end
pnl.Visible=false
ovl.Visible=false
pcall(sbr,false)
btn.Visible=true
bsc.Scale=scl*0.7
TH.bt=anim(TH.bt,bsc,0.25,E.Back,D.Out,{ Scale=scl })
end)
end
end
local function toggle()
setOpen(not op)
end
ovl.InputBegan:Connect(function(input)
if input.UserInputType==UT.MouseButton1
or input.UserInputType==UT.Touch then
setOpen(false)
end
end)
cbt.Activated:Connect(function()
setOpen(false)
end)
local mvd,act=false,nil
local start,stp,dsz=Vector2.zero,nil,Vector2.zero
btn.InputBegan:Connect(function(input)
if input.UserInputType~=UT.MouseButton1
and input.UserInputType~=UT.Touch then
return
end
if act then
return
end
BTN.gen=BTN.gen+1
mvd,act=false,input
start=V2(input.Position.X,input.Position.Y)
stp=btn.Position
local a=btn.AbsoluteSize
dsz=V2(a.X,a.Y)
TH.bt=anim(TH.bt,bsc,0.1,E.Quad,D.Out,{ Scale=scl*0.92 })
input.Changed:Connect(function()
if input.UserInputState~=Enum.UserInputState.End or act~=input then
return
end
act=nil
if mvd then
BTN.tap=-1
TH.bt=anim(TH.bt,bsc,0.12,E.Quad,D.Out,{ Scale=scl })
return
end
local now=os.clock()
if BTN.tap>=0 and now-BTN.tap<=0.32 then
BTN.tap=-1
BTN.lock=not BTN.lock
BTN.s.Color=BTN.lock and C.accent or C.border
BTN.s.Thickness=BTN.lock and 2 or 1
btn:SetAttribute("CMLocked",BTN.lock)
else
BTN.tap=now
BTN.gen=BTN.gen+1
local g=BTN.gen
T.delay(0.34,function()
if BTN.gen==g then
BTN.tap=-1
toggle()
end
end)
end
end)
end)
UIS.InputChanged:Connect(function(input)
if not act or BTN.lock then
return
end
if act.UserInputType==UT.Touch then
if input~=act then
return
end
elseif input.UserInputType~=UT.MouseMovement then
return
end
local p=V2(input.Position.X,input.Position.Y)
local d=p-start
if not mvd and d.Magnitude>M.max(6,6*scl) then
mvd=true
end
if not mvd then
return
end
local v=vp()
btn.Position=UO(
M.clamp(stp.X.Offset+d.X,0,M.max(0,v.X-dsz.X)),M.clamp(stp.Y.Offset+d.Y,0,M.max(0,v.Y-dsz.Y))
)
end)
local flg,fcn,jmu,ctr=false,nil,0,nil
local inj=false
local function gct()
if ctr then
return ctr
end
pcall(function()
local ps=LP:FindFirstChild("PlayerScripts")
if ps then
local pm=require(ps:WaitForChild("PlayerModule",5))
if pm and pm.GetControls then
ctr=pm:GetControls()
end
end
end)
return ctr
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
if fcn then
fcn:Disconnect()
fcn=nil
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
if fcn then
fcn:Disconnect()
fcn=nil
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
vel.Velocity=Z
vel.Parent=hrp
local gyro=Instance.new("BodyGyro")
gyro.Name="CMFlyGyro"
gyro.MaxTorque=V3(1e5,1e5,1e5)
gyro.P=10000
gyro.D=500
gyro.CFrame=hrp.CFrame
gyro.Parent=hrp
local tco=UIS.TouchEnabled and not UIS.KeyboardEnabled
local ctrl=tco and gct()
fcn=Run.RenderStepped:Connect(function()
if not vel.Parent or not gyro.Parent or not hrp.Parent or not hum.Parent then
return
end
local cam=workspace.CurrentCamera
if not cam then
return
end
local cc=cam.CFrame
local look,right=cc.LookVector,cc.RightVector
local dir=Z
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
local fwd,sd=0,0
local mv=Z
if ctrl then
local ok,v=pcall(function()
return ctrl:GetMoveVector()
end)
if ok and typeof(v)=="Vector3" then
mv=v
end
end
if mv.Magnitude>0.05 then
fwd,sd=-mv.Z,mv.X
else
local md=hum.MoveDirection
if md.Magnitude>0.05 then
fwd,sd=md:Dot(fl),md:Dot(fr)
end
end
dir += look*fwd+fr*sd
if os.clock()<jmu then
dir += UP
end
end
vel.Velocity=dir.Magnitude>0.001 and dir.Unit*GE.fval or Z
gyro.CFrame=cc
end)
end
UIS.JumpRequest:Connect(function()
if flg then
jmu=os.clock()+0.25
elseif inj then
local ch=LP.Character
local h=ch and ch:FindFirstChildOfClass("Humanoid")
if h then
h:ChangeState(Enum.HumanoidStateType.Jumping)
end
end
end)
local function efy(ch)
local hum=ch:WaitForChild("Humanoid",5)
ch:WaitForChild("HumanoidRootPart",5)
if not hum then
return
end
T.wait(0.1)
if flg and LP.Character==ch then
sfl()
end
end
local function sfy(v)
flg=v
if v then
local ch=LP.Character
if ch and ch:FindFirstChild("HumanoidRootPart") and ch:FindFirstChildOfClass("Humanoid") then
sfl()
elseif ch then
T.spawn(efy,ch)
end
else
spf()
end
end
LP.CharacterAdded:Connect(function(ch)
if flg then
T.spawn(efy,ch)
end
if spd then
T.spawn(function()
local h=ch:WaitForChild("Humanoid",5)
if h and spd then
spdBase=h.WalkSpeed
sldUp()
h.WalkSpeed=spdVal
end
end)
end
end)
local ncp,ncc,ncs=false,nil,{}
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
ncp=v
if v then
nca()
if not ncc then
ncc=Run.Stepped:Connect(function()
if ncp then
nca()
end
end)
end
else
snc()
end
end
local esp,eid,ebx,etg=false,0,{},{}
eo.tcon=nil
eo.trclear=function()
for _,f in pairs(eo.trc) do
f:Destroy()
end
eo.trc={}
end
eo.trup=function()
local cam=workspace.CurrentCamera
if not cam then
return
end
local v=vp()
local sx,sy=v.X*0.5,v.Y*0.5
local seen={}
for _,p in ipairs(Players:GetPlayers()) do
if p~=LP then
seen[p]=true
local ch=p.Character
local hrp=ch and ch:FindFirstChild("HumanoidRootPart")
if hrp then
local cc=cam.CFrame
local cp=hrp.Position-cc.Position
local front=cp:Dot(cc.LookVector)
local dx,dy
if front>0.05 then
local sp=cam:WorldToViewportPoint(hrp.Position)
dx,dy=(sp.X or sx)-sx,(sp.Y or sy)-sy
else
local bx=cp:Dot(cc.RightVector)
local by=M.max(-cp:Dot(cc.UpVector)*0.35,0)+(-front)*0.35
local bl=M.sqrt(bx*bx+by*by)
if bl<0.001 then
bx,by=0,1
else
bx,by=bx/bl,by/bl
end
local ex=bx>0 and (v.X-sx)/bx or bx<0 and sx/(-bx) or 1e9
local ey=by>0 and (v.Y-sy)/by or by<0 and sy/(-by) or 1e9
local el=M.min(ex,ey)
dx,dy=bx*el,by*el
end
local len=M.sqrt(dx*dx+dy*dy)
local f=eo.trc[p]
if not f or not f.Parent then
f=mk("Frame",{
Name="CMTracer",AnchorPoint=V2(0.5,0.5),BackgroundColor3=RGB(255,255,255),BorderSizePixel=0,ZIndex=2,
},gui)
eo.trc[p]=f
end
f.Position=UO(sx+dx*0.5,sy+dy*0.5)
f.Size=UO(len,2)
f.Rotation=M.deg(M.atan2(dy,dx))
f.Visible=len>0.001
elseif eo.trc[p] then
eo.trc[p]:Destroy()
eo.trc[p]=nil
end
end
end
for p,f in pairs(eo.trc) do
if not seen[p] then
f:Destroy()
eo.trc[p]=nil
end
end
end
eo.trset=function(on)
if eo.tcon then
eo.tcon:Disconnect()
eo.tcon=nil
end
eo.trclear()
if on and esp then
eo.trup()
eo.tcon=Run.RenderStepped:Connect(function()
if esp and eo.tr then
eo.trup()
end
end)
end
end
local function sesp()
esp=false
eo.trset(false)
eid+=1
for _,b in pairs(ebx) do
b:Destroy()
end
for _,g in pairs(etg) do
g:Destroy()
end
ebx={}
etg={}
end
local function setsp(v)
esp=v
if not v then
sesp()
return
end
eid+=1
local id=eid
T.spawn(function()
while esp and id==eid do
local lch=LP.Character
local lhrp=lch and lch:FindFirstChild("HumanoidRootPart")
for _,p in ipairs(Players:GetPlayers()) do
if p~=LP then
local ch=p.Character
if ch then
local b=ebx[p]
if not b or b.Parent~=ch then
if b then
b:Destroy()
end
b=mk("Highlight",{ Adornee=ch,OutlineColor=Color3.new(1,1,1),FillTransparency=1,OutlineTransparency=0,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop },ch)
ebx[p]=b
end
local hrp=ch:FindFirstChild("HumanoidRootPart")
if hrp then
local g=etg[p]
if not g or g.Parent~=ch or g.Adornee~=hrp then
if g then
g:Destroy()
end
g=mk("BillboardGui",{
Adornee=hrp,AlwaysOnTop=true,MaxDistance=1000,Size=UO(200,64),StudsOffset=V3(0,3,0),Enabled=false,},ch)
mk("TextLabel",{
Name="L",BackgroundTransparency=1,Size=U2(1,0,1,0),Font=FM,TextSize=16,TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0.2,TextStrokeColor3=Color3.new(0,0,0),Text="",},g)
etg[p]=g
end
local lines={}
if eo.nm then
lines[#lines+1]=p.DisplayName
end
local hum=ch:FindFirstChildOfClass("Humanoid")
if eo.hp and hum then
lines[#lines+1]=M.floor(hum.Health+0.5).." "..tr("hp")
end
if eo.ds and lhrp then
lines[#lines+1]=M.floor((hrp.Position-lhrp.Position).Magnitude+0.5).." "..tr("mtr")
end
local tl=g:FindFirstChild("L")
if #lines>0 then
g.Enabled=true
if tl then
tl.Text=table.concat(lines,"\n")
end
else
g.Enabled=false
end
end
end
end
end
for p,b in pairs(ebx) do
if not b.Parent then
ebx[p]=nil
end
end
for p,g in pairs(etg) do
if not g.Parent then
g:Destroy()
etg[p]=nil
end
end
T.wait(0.2)
end
end)
eo.trset(eo.tr)
end
local function sps(v)
spd=v
local ch=LP.Character
local hum=ch and ch:FindFirstChildOfClass("Humanoid")
if v then
if hum then
spdBase=hum.WalkSpeed
if not spdSet then
spdVal=M.min(100,spdBase*2)
end
sldUp()
hum.WalkSpeed=spdVal
elseif ch then
T.spawn(function()
local h=ch:WaitForChild("Humanoid",5)
if h and spd then
spdBase=h.WalkSpeed
if not spdSet then
spdVal=M.min(100,spdBase*2)
end
sldUp()
h.WalkSpeed=spdVal
end
end)
end
elseif hum and spdBase then
hum.WalkSpeed=spdBase
end
end
AU.getc=function()
local p=THP[AU.col] or THP.black
return p.dot
end
local function auUpd()
local ch=LP.Character
local hrp=ch and ch:FindFirstChild("HumanoidRootPart")
if not hrp then
for i,p in ipairs(AU.parts) do
if p.Transparency~=1 then
p.Transparency=1
end
local l=AU.lights[i]
if l and l.Enabled then
l.Enabled=false
end
end
return
end
local now=os.clock()
if AU.kind=="ring" then
local c=AU.cfg
local spin=now*c.spin
local tiltX=c.tx+M.sin(now*0.75)*0.09
local tiltZ=c.tz+M.cos(now*0.61)*0.07
local yy=c.y+M.sin(now*1.2)*0.12
local grp=CFrame.new(hrp.Position+V3(0,yy,0))*CFrame.Angles(0,spin,0)*CFrame.Angles(tiltX,0,tiltZ)
for i,p in ipairs(AU.parts) do
local a=(i-1)*c.step
p.CFrame=grp*CFrame.new(M.cos(a)*c.r,0,M.sin(a)*c.r)*CFrame.Angles(0,-a,0)
if p.Transparency~=0.18 then
p.Transparency=0.18
end
local l=AU.lights[i]
if l and not l.Enabled then
l.Enabled=true
end
end
return
end
if AU.kind=="wings" then
local c=AU.cfg
local flap=c.base+M.sin(now*c.rate)*c.amp
local base=hrp.CFrame*CFrame.new(0,c.y,c.z+M.sin(now*0.8)*0.04)
for i,p in ipairs(AU.parts) do
local d=c[i]
local s=d.s
p.CFrame=base*CFrame.Angles(0,-c.sweep*s,0)*CFrame.Angles(0,0,flap*s)*d.cf
if p.Transparency~=0.18 then
p.Transparency=0.18
end
local l=AU.lights[i]
if l and not l.Enabled then
l.Enabled=true
end
end
return
end
if AU.kind=="scan" then
local c=AU.cfg
local h=c.h
local s=0.5-0.5*M.cos(now*c.sp)
local yb,yt=c.y0,c.y0+h
for i,p in ipairs(AU.parts) do
local d=c[i]
local fy=d.dir>0 and yb+h*s or yt-h*s
if d.k=="front" then
p.CFrame=CFrame.new(hrp.Position+V3(0,fy,0))*CFrame.Angles(0,0,M.pi/2)
if p.Transparency~=0.18 then
p.Transparency=0.18
end
else
local lo,hi=yb,fy
if d.dir<0 then
lo,hi=fy,yt
end
local hh=M.max(0.06,hi-lo)
p.Size=V3(hh,6.4,6.4)
p.CFrame=CFrame.new(hrp.Position+V3(0,(lo+hi)*0.5,0))*CFrame.Angles(0,0,M.pi/2)
if p.Transparency~=0.78 then
p.Transparency=0.78
end
end
local l=AU.lights[i]
if l and not l.Enabled then
l.Enabled=true
end
end
return
end
for i,p in ipairs(AU.parts) do
local c=AU.cfg[i]
local a=now*c.sp+c.ph
local rad=c.r+M.sin(now*1.1+c.ph)*0.55
local yy=c.y+M.sin(now*1.6+c.ph)*c.h
local pos=hrp.Position+V3(M.cos(a)*rad,yy,M.sin(a)*rad)
p.CFrame=CFrame.new(pos)*CFrame.Angles(now*1.4+c.ph,now*1.1+c.ph*0.7,now*0.9+c.ph)
if p.Transparency~=0.18 then
p.Transparency=0.18
end
local l=AU.lights[i]
if l and not l.Enabled then
l.Enabled=true
end
end
end
AU.recolor=function()
local col=AU.getc()
for i,p in ipairs(AU.parts) do
p.Color=col
local l=AU.lights[i]
if l then
l.Color=col
end
end
end
AU.pick=function(k)
if not THP[k] then
return
end
AU.col=k
AU.recolor()
for _,d in ipairs(AU.dots) do
local on=d.k==k
d.ck.Visible=on
Tw:Create(d.f,TI(0.16,E.Back,D.Out),{ Size=UO(on and 29 or 26,on and 29 or 26),BackgroundTransparency=on and 0 or 0.12 }):Play()
Tw:Create(d.s,TI(0.16,E.Quad,D.Out),{ Color=on and RGB(255,255,255) or d.r,Thickness=on and 2.5 or 1.5,Transparency=on and 0 or 0.5 }):Play()
end
end
local function setAura(v)
if v then
if AU.on then
return
end
AU.on=true
for i=1,#AU.parts do
AU.parts[i]:Destroy()
end
AU.parts={}
AU.lights={}
AU.cfg={}
local auc=AU.getc()
if AU.kind=="wings" then
local fp={
{ a=70,l=2.8,w=0.52 },
{ a=59,l=3.5,w=0.58 },
{ a=48,l=4.2,w=0.64 },
{ a=37,l=4.8,w=0.70 },
{ a=26,l=5.0,w=0.74 },
{ a=15,l=4.9,w=0.76 },
{ a=4,l=4.5,w=0.74 },
{ a=-7,l=4.0,w=0.70 },
{ a=-18,l=3.4,w=0.64 },
{ a=-29,l=2.8,w=0.58 },
{ a=-40,l=2.1,w=0.50 },
}
local fc={
{ a=66,l=1.9,w=0.78 },
{ a=50,l=2.3,w=0.86 },
{ a=34,l=2.6,w=0.92 },
{ a=18,l=2.6,w=0.90 },
{ a=2,l=2.3,w=0.84 },
{ a=-14,l=1.9,w=0.76 },
{ a=-30,l=1.4,w=0.64 },
}
AU.cfg={ rate=1.1,amp=0.30,base=0.16,sweep=0.22,y=0.55,z=0.85 }
local idx=0
for _,side in ipairs({1,-1}) do
for fi,f in ipairs(fp) do
local a=M.rad(f.a)
local d=f.l/2+0.16
local lx=M.cos(a)*d
local ly=M.sin(a)*d
local lz=0.03+(fi-1)*0.018
local lc=CFrame.new(side*lx,ly,lz)*CFrame.Angles(0,0,side>0 and a or M.pi-a)
idx=idx+1
local p=Instance.new("Part")
p.Name="CMAura"
p.Size=V3(f.l,f.w,0.17)
p.Anchored=true
p.CanCollide=false
p.CanTouch=false
p.CanQuery=false
p.CastShadow=false
p.Material=Enum.Material.Neon
p.Color=auc
p.Transparency=0.18
p.TopSurface=Enum.SurfaceType.Smooth
p.BottomSurface=Enum.SurfaceType.Smooth
if fi==5 then
local l=Instance.new("PointLight")
l.Color=auc
l.Brightness=3
l.Range=11
l.Shadows=false
l.Parent=p
AU.lights[idx]=l
end
p.Parent=workspace
AU.parts[idx]=p
AU.cfg[idx]={ s=side,cf=lc }
end
for fi,f in ipairs(fc) do
local a=M.rad(f.a)
local d=f.l/2+0.1
local lx=M.cos(a)*d
local ly=M.sin(a)*d
local lz=0.09+(fi-1)*0.02
local lc=CFrame.new(side*lx,ly,lz)*CFrame.Angles(0,0,side>0 and a or M.pi-a)
idx=idx+1
local p=Instance.new("Part")
p.Name="CMAura"
p.Size=V3(f.l,f.w,0.17)
p.Anchored=true
p.CanCollide=false
p.CanTouch=false
p.CanQuery=false
p.CastShadow=false
p.Material=Enum.Material.Neon
p.Color=auc
p.Transparency=0.18
p.TopSurface=Enum.SurfaceType.Smooth
p.BottomSurface=Enum.SurfaceType.Smooth
p.Parent=workspace
AU.parts[idx]=p
AU.cfg[idx]={ s=side,cf=lc }
end
end
elseif AU.kind=="ring" then
local n,r=24,4.2
AU.cfg={ r=r,step=2*M.pi/n,spin=1.25,tx=M.rad(24),tz=M.rad(10),y=0 }
for i=1,n do
local p=Instance.new("Part")
p.Name="CMAura"
p.Size=V3(0.22,0.22,1.16)
p.Anchored=true
p.CanCollide=false
p.CanTouch=false
p.CanQuery=false
p.CastShadow=false
p.Material=Enum.Material.Neon
p.Color=auc
p.Transparency=0.18
p.TopSurface=Enum.SurfaceType.Smooth
p.BottomSurface=Enum.SurfaceType.Smooth
if (i-1)%4==0 then
local l=Instance.new("PointLight")
l.Color=auc
l.Brightness=3
l.Range=11
l.Shadows=false
l.Parent=p
AU.lights[i]=l
end
p.Parent=workspace
AU.parts[i]=p
end
elseif AU.kind=="scan" then
AU.cfg={ h=5.8,y0=-2.6,sp=1.5 }
for i=1,4 do
local front=i>2
local dir=i%2==1 and 1 or -1
local p=Instance.new("Part")
p.Name="CMAura"
p.Shape=Enum.PartType.Cylinder
p.Size=front and V3(0.14,6.8,6.8) or V3(0.06,6.4,6.4)
p.Anchored=true
p.CanCollide=false
p.CanTouch=false
p.CanQuery=false
p.CastShadow=false
p.Material=Enum.Material.Neon
p.Color=auc
p.Transparency=front and 0.18 or 0.78
p.TopSurface=Enum.SurfaceType.Smooth
p.BottomSurface=Enum.SurfaceType.Smooth
if front then
local l=Instance.new("PointLight")
l.Color=auc
l.Brightness=3
l.Range=11
l.Shadows=false
l.Parent=p
AU.lights[i]=l
end
p.Parent=workspace
AU.parts[i]=p
AU.cfg[i]={ k=front and "front" or "fill",dir=dir }
end
else
local cfg={
{ r=4.4,y=0.8,sp=1.35,ph=0.2,h=0.7 },
{ r=5.1,y=-0.6,sp=-1.1,ph=1.4,h=0.6 },
{ r=4.0,y=2.1,sp=1.65,ph=2.7,h=0.8 },
{ r=5.5,y=0.2,sp=-0.9,ph=3.8,h=0.9 },
{ r=4.7,y=-1.6,sp=1.2,ph=4.9,h=0.5 },
{ r=4.9,y=1.8,sp=-1.45,ph=5.7,h=0.7 },
}
for i,c in ipairs(cfg) do
local p=Instance.new("Part")
p.Name="CMAura"
p.Size=V3(1.15,1.15,1.15)
p.Anchored=true
p.CanCollide=false
p.CanTouch=false
p.CanQuery=false
p.CastShadow=false
p.Material=Enum.Material.Neon
p.Color=auc
p.Transparency=0.18
p.TopSurface=Enum.SurfaceType.Smooth
p.BottomSurface=Enum.SurfaceType.Smooth
local l=Instance.new("PointLight")
l.Color=auc
l.Brightness=3
l.Range=11
l.Shadows=false
l.Parent=p
p.Parent=workspace
AU.parts[i]=p
AU.lights[i]=l
AU.cfg[i]=c
end
end
if AU.conn then
AU.conn:Disconnect()
end
AU.conn=Run.RenderStepped:Connect(auUpd)
auUpd()
else
AU.on=false
if AU.conn then
AU.conn:Disconnect()
AU.conn=nil
end
for _,p in ipairs(AU.parts) do
p:Destroy()
end
AU.parts={}
AU.lights={}
AU.cfg={}
end
end
AU.ust=function()
for _,d in ipairs(AU.tbs) do
local on=d.k==AU.kind
d.b.BackgroundColor3=on and C.sel or C.surf
d.s.Color=on and C.accent or C.border
d.l.TextColor3=on and C.accent or C.muted
end
end
AU.skind=function(k)
if k~="cubes" and k~="ring" and k~="wings" and k~="scan" then
return
end
if AU.kind==k then
return
end
AU.kind=k
AU.ust()
if AU.on then
setAura(false)
setAura(true)
end
end
JC.getc=function()
local p=THP[JC.col] or THP.black
return p.dot
end
JC.ground=function(ch,hrp)
local ok,gy=pcall(function()
if not workspace.Raycast then
return nil
end
local rp=RaycastParams.new()
rp.FilterDescendantsInstances={ ch }
local hit=workspace:Raycast(hrp.Position,V3(0,-16,0),rp)
return hit and hit.Position.Y or nil
end)
if ok and type(gy)=="number" then
return gy
end
return hrp.Position.Y-2.6
end
JC.recolor=function()
local col=JC.getc()
for _,ring in ipairs(JC.rings) do
for _,p in ipairs(ring.parts) do
if p then
p.Color=col
end
end
end
end
JC.pick=function(k)
if not THP[k] then
return
end
JC.col=k
JC.recolor()
for _,d in ipairs(JC.dots) do
local on=d.k==k
d.ck.Visible=on
Tw:Create(d.f,TI(0.16,E.Back,D.Out),{ Size=UO(on and 29 or 26,on and 29 or 26),BackgroundTransparency=on and 0 or 0.12 }):Play()
Tw:Create(d.s,TI(0.16,E.Quad,D.Out),{ Color=on and RGB(255,255,255) or d.r,Thickness=on and 2.5 or 1.5,Transparency=on and 0 or 0.5 }):Play()
end
end
JC.clear=function()
for _,ring in ipairs(JC.rings) do
for _,p in ipairs(ring.parts) do
if p and p.Parent then
p:Destroy()
end
end
end
JC.rings={}
end
JC.spawn=function(ch)
if not JC.on or not ch then
return
end
local hrp=ch:FindFirstChild("HumanoidRootPart")
if not hrp then
return
end
local now=os.clock()
if JC.last and now-JC.last<0.35 then
return
end
JC.last=now
local gy=JC.ground(ch,hrp)
local col=JC.getc()
local parts={}
local n,r=28,3.3
local step=2*M.pi/n
local seg=2*M.sin(M.pi/n)*r*1.12
for i=1,n do
local a=(i-1)*step
local p=Instance.new("Part")
p.Name="CMJumpCircle"
p.Size=V3(0.34,0.08,seg)
p.Anchored=true
p.CanCollide=false
p.CanTouch=false
p.CanQuery=false
p.CastShadow=false
p.Material=Enum.Material.Neon
p.Color=col
p.Transparency=0.15
p.TopSurface=Enum.SurfaceType.Smooth
p.BottomSurface=Enum.SurfaceType.Smooth
p.CFrame=CFrame.new(hrp.Position.X+M.cos(a)*r,gy+0.07,hrp.Position.Z+M.sin(a)*r)*CFrame.Angles(0,-a,0)
p.Parent=workspace
parts[i]=p
end
local ring={ parts=parts }
table.insert(JC.rings,ring)
while #JC.rings>6 do
local old=table.remove(JC.rings,1)
for _,p in ipairs(old.parts) do
if p and p.Parent then
p:Destroy()
end
end
end
T.delay(2.8,function()
if not JC.on then
return
end
local alive=false
for _,rr in ipairs(JC.rings) do
if rr==ring then
alive=true
break
end
end
if not alive then
return
end
for _,p in ipairs(parts) do
if p and p.Parent then
Tw:Create(p,TI(0.8,E.Quad,D.In),{ Transparency=1 }):Play()
end
end
end)
T.delay(3.7,function()
for i=#JC.rings,1,-1 do
if JC.rings[i]==ring then
table.remove(JC.rings,i)
for _,p in ipairs(parts) do
if p and p.Parent then
p:Destroy()
end
end
break
end
end
end)
end
JC.bind=function(ch)
if JC.jconn then
JC.jconn:Disconnect()
JC.jconn=nil
end
JC.hum=nil
if not JC.on or not ch then
return
end
local hum=ch:FindFirstChildOfClass("Humanoid")
if not hum then
T.spawn(function()
local h=ch:WaitForChild("Humanoid",5)
if JC.on and h and LP.Character==ch then
JC.bind(ch)
end
end)
return
end
JC.hum=hum
JC.jconn=hum.Jumping:Connect(function()
if JC.on and LP.Character==ch then
JC.spawn(ch)
end
end)
end
JC.set=function(v)
if v then
if JC.on then
return
end
JC.on=true
JC.bind(LP.Character)
if not JC.cach then
JC.cach=LP.CharacterAdded:Connect(function(ch)
if JC.on then
JC.bind(ch)
end
end)
end
else
JC.on=false
JC.last=nil
if JC.jconn then
JC.jconn:Disconnect()
JC.jconn=nil
end
if JC.cach then
JC.cach:Disconnect()
JC.cach=nil
end
JC.hum=nil
JC.clear()
end
end
UF.setLow=function(v)
if v==UF.lg then
return
end
UF.lg=v
if v then
local function sv(obj,prop)
local ok,val=pcall(function()
return obj[prop]
end)
if ok and val~=nil and type(val)~="table" and type(val)~="function" then
UF.save[#UF.save+1]={ obj=obj,prop=prop,val=val }
return true
end
return false
end
local function set(obj,prop,val)
if sv(obj,prop) then
pcall(function()
obj[prop]=val
end)
end
end
set(LT,"GlobalShadows",false)
set(LT,"ShadowSoftness",0)
set(LT,"EnvironmentDiffuseScale",0)
set(LT,"EnvironmentSpecularScale",0)
set(LT,"Brightness",1)
pcall(function()
for _,d in ipairs(LT:GetDescendants()) do
local ok,en=pcall(function()
return d.Enabled
end)
if ok and type(en)=="boolean" then
UF.save[#UF.save+1]={ obj=d,prop="Enabled",val=en }
pcall(function()
d.Enabled=false
end)
elseif d.ClassName=="Atmosphere" then
local ok2,dn=pcall(function()
return d.Density
end)
if ok2 and type(dn)=="number" then
UF.save[#UF.save+1]={ obj=d,prop="Density",val=dn }
pcall(function()
d.Density=0
end)
end
end
end
end)
else
for i=#UF.save,1,-1 do
local s=UF.save[i]
pcall(function()
s.obj[s.prop]=s.val
end)
UF.save[i]=nil
end
end
end
UF.setAfk=function(v)
if v==UF.afk then
return
end
UF.afk=v
if v then
if not UF.acon then
UF.acon=LP.Idled:Connect(function()
local done=false
pcall(function()
local vu=VirtualUser
if vu then
local did=false
if vu.CaptureController then
vu:CaptureController()
did=true
end
if vu.ClickButton1 then
vu:ClickButton1(V2(0,0))
did=true
end
if vu.Button1Down and vu.Button1Up then
vu:Button1Down(V2(0,0))
vu:Button1Up(V2(0,0))
did=true
end
done=did
end
end)
if not done then
pcall(function()
local kp=keypress
local kr=keyrelease
if kp then
kp(32)
end
if kr then
kr(32)
end
end)
end
end)
end
else
if UF.acon then
UF.acon:Disconnect()
UF.acon=nil
end
end
end
local vw="home"
local function gcol(col)
for _,part in ipairs(gps) do
Tw:Create(part,TI(0.15),{ BackgroundColor3=col }):Play()
end
Tw:Create(rst,TI(0.15),{ Color=col }):Play()
end
local function svw(v)
vw=v
local ch=v=="cheats"
local st=v=="settings"
local vs=v=="visuals"
local ut=v=="utility"
local hd=v=="hud"
sr.Visible=ch
AU.vsr.Visible=vs
UF.vr.Visible=ut
HD.vr.Visible=hd
pl.Visible=st
THU.tpl.Visible=st
hm.Visible=not ch and not st and not vs and not ut and not hd
if ch then
r1c.Scale=0.92
TH.r1=anim(TH.r1,r1c,0.2,E.Back,D.Out,{ Scale=1 })
r2c.Scale=0.92
TH.r2=anim(TH.r2,r2c,0.2,E.Back,D.Out,{ Scale=1 })
r3c.Scale=0.92
TH.r3=anim(TH.r3,r3c,0.2,E.Back,D.Out,{ Scale=1 })
r4c.Scale=0.92
TH.r4=anim(TH.r4,r4c,0.2,E.Back,D.Out,{ Scale=1 })
r5c.Scale=0.92
TH.r5=anim(TH.r5,r5c,0.2,E.Back,D.Out,{ Scale=1 })
elseif st then
psc.Scale=0.92
TH.pl=anim(TH.pl,psc,0.2,E.Back,D.Out,{ Scale=1 })
THU.tsc.Scale=0.92
TH.pt=anim(TH.pt,THU.tsc,0.2,E.Back,D.Out,{ Scale=1 })
elseif vs then
AU.sc.Scale=0.92
TH.ar=anim(TH.ar,AU.sc,0.2,E.Back,D.Out,{ Scale=1 })
elseif ut then
UF.lsc.Scale=0.92
TH.ut=anim(TH.ut,UF.lsc,0.2,E.Back,D.Out,{ Scale=1 })
elseif hd then
HD.sc.Scale=0.92
TH.hd=anim(TH.hd,HD.sc,0.2,E.Back,D.Out,{ Scale=1 })
else
hsc.Scale=0.92
TH.hm=anim(TH.hm,hsc,0.22,E.Back,D.Out,{ Scale=1 })
end
Tw:Create(ctb,TI(0.18),{ BackgroundColor3=ch and C.sel or C.surf,TextColor3=ch and C.accent or C.text }):Play()
Tw:Create(cts,TI(0.18),{ Color=ch and C.accent or C.border }):Play()
Tw:Create(AU.vtb,TI(0.18),{ BackgroundColor3=vs and C.sel or C.surf,TextColor3=vs and C.accent or C.text }):Play()
Tw:Create(AU.vts,TI(0.18),{ Color=vs and C.accent or C.border }):Play()
Tw:Create(UF.tb,TI(0.18),{ BackgroundColor3=ut and C.sel or C.surf,TextColor3=ut and C.accent or C.text }):Play()
Tw:Create(UF.ts,TI(0.18),{ Color=ut and C.accent or C.border }):Play()
Tw:Create(HD.tb,TI(0.18),{ BackgroundColor3=hd and C.sel or C.surf,TextColor3=hd and C.accent or C.text }):Play()
Tw:Create(HD.ts,TI(0.18),{ Color=hd and C.accent or C.border }):Play()
gcol(st and C.accent or C.muted)
end
local function slg(l)
LANG=l
local en=l=="en"
blb.Text=tr("menu")
ctb.Text=tr("cheats")
AU.vtb.Text=tr("visuals")
flb.Text=tr("fly")
nlb.Text=tr("noclip")
elb.Text=tr("esp")
wlb.Text=tr("speed")
ijb.Text=tr("inf")
AU.lb.Text=tr("aura")
AU.tl.Text=tr("atp")
AU.cub.Text=tr("cubes")
AU.rng.Text=tr("ring")
AU.wng.Text=tr("wings")
AU.scn.Text=tr("scan")
AU.cl.Text=tr("clr")
UF.tb.Text=tr("util")
UF.llb.Text=tr("lowg")
UF.lst.Text=UF.lg and tr("on") or tr("off")
UF.alb.Text=tr("afk")
UF.ast.Text=UF.afk and tr("on") or tr("off")
HD.tb.Text=tr("hud")
HD.lb.Text=tr("fps")
HD.unit.Text=tr("fps")
HD.st.Text=HD.on and tr("on") or tr("off")
HD.plb.Text=tr("png")
HD.punit.Text=tr("ping")
HD.prst.Text=HD.pon and tr("on") or tr("off")
HD.hup()
JC.lb.Text=tr("jmp")
JC.cl.Text=tr("clr")
ecl.slb.Text=tr("speed")
ecl.hp.Text=tr("shp")
ecl.ds.Text=tr("sds")
ecl.nm.Text=tr("snm")
ecl.tr.Text=tr("trc")
GE.flb.Text=tr("speed")
THU.label.Text=tr("thm")
sts.Text=flg and tr("on") or tr("off")
nst.Text=ncp and tr("on") or tr("off")
est.Text=esp and tr("on") or tr("off")
wst.Text=spd and tr("on") or tr("off")
ijst.Text=inj and tr("on") or tr("off")
AU.st.Text=AU.on and tr("on") or tr("off")
JC.st.Text=JC.on and tr("on") or tr("off")
msl.Text=tr("msg")
lnk.Text=URL
ebn.TextColor3=en and C.text or C.muted
rbn.TextColor3=en and C.muted or C.text
TH.th=anim(TH.th,thb,0.22,E.Back,D.Out,{
Position=en and U2(0,4,0,4) or U2(0.5,0,0,4),})
end
ctb.Activated:Connect(function()
svw(vw=="cheats" and "home" or "cheats")
end)
AU.vtb.Activated:Connect(function()
svw(vw=="visuals" and "home" or "visuals")
end)
UF.tb.Activated:Connect(function()
svw(vw=="utility" and "home" or "utility")
end)
HD.tb.Activated:Connect(function()
svw(vw=="hud" and "home" or "hud")
end)
gbt.Activated:Connect(function()
gsc.Scale=0.85
TH.gr=anim(TH.gr,gsc,0.22,E.Back,D.Out,{ Scale=1 })
svw(vw=="settings" and "home" or "settings")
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
T.delay(1.8,function()
if lnk and lnk.Parent then
lnk.Text=URL
end
end)
end
end)
ebn.Activated:Connect(function()
slg("en")
end)
rbn.Activated:Connect(function()
slg("ru")
end)
local ti=TI(0.18,E.Quad,D.Out)
local function upd(kn,sw2,str,st,on)
Tw:Create(kn,ti,{ Position=UO(on and 28 or 4,4) }):Play()
Tw:Create(sw2,ti,{ BackgroundColor3=on and C.accent or C.off }):Play()
Tw:Create(str,ti,{ Color=on and C.accent or C.border,Transparency=on and 0.25 or 0 }):Play()
st.Text=on and tr("on") or tr("off")
st.TextColor3=on and C.accent or C.muted
end
local function u1()
upd(knob,sw,r1s,sts,flg)
end
row.Activated:Connect(function()
sfy(not flg)
u1()
end)
local function u2()
upd(nkb,nsw,r2s,nst,ncp)
end
row2.Activated:Connect(function()
setnc(not ncp)
u2()
end)
local function u3()
upd(ekb,esw,r3s,est,esp)
end
row3.Activated:Connect(function()
setsp(not esp)
u3()
end)
local function u4()
upd(wkb,wsw,r4s,wst,spd)
end
row4.Activated:Connect(function()
sps(not spd)
u4()
end)
local function u5()
upd(ijkb,ijsw,r5s,ijst,inj)
end
row5.Activated:Connect(function()
inj=not inj
u5()
end)
local function u6()
upd(AU.kn,AU.sw,AU.rs,AU.st,AU.on)
end
AU.r.Activated:Connect(function()
setAura(not AU.on)
u6()
end)
local function u7()
upd(HD.kn,HD.sw,HD.rs,HD.st,HD.on)
end
HD.r.Activated:Connect(function()
HD.set(not HD.on)
u7()
end)
local function u8()
upd(HD.prkn,HD.prsw,HD.prs,HD.prst,HD.pon)
end
HD.pr.Activated:Connect(function()
HD.pset(not HD.pon)
u8()
end)
local function u9()
upd(UF.lkn,UF.lsw,UF.lrs,UF.lst,UF.lg)
end
UF.lr.Activated:Connect(function()
UF.setLow(not UF.lg)
u9()
end)
local function u10()
upd(UF.akn,UF.asw,UF.ars,UF.ast,UF.afk)
end
UF.ar.Activated:Connect(function()
UF.setAfk(not UF.afk)
u10()
end)
JC.r.Activated:Connect(function()
JC.set(not JC.on)
upd(JC.kn,JC.sw,JC.rs,JC.st,JC.on)
end)
local function clb(x,y)
local v=vp()
return M.clamp(x,0,M.max(0,v.X-BW*scl)),M.clamp(y,0,M.max(0,v.Y-BH*scl))
end
local function asc()
scl=csc()
bsc.Scale=scl
psl.Scale=scl
HD.fsc.Scale=scl
HD.pwsc.Scale=scl
local v=vp()
local cx=M.floor(M.clamp(v.X/2-HD.w*scl/2,0,M.max(0,v.X-HD.w*scl)))
local fy=M.floor(M.clamp(v.Y/2-HD.h*scl-4*scl,0,M.max(0,v.Y-HD.h*scl)))
local py=M.floor(M.clamp(v.Y/2+4*scl,0,M.max(0,v.Y-HD.h*scl)))
local function hp(win,st,cy)
if st and not st.moved then
win.Position=UO(cx,cy)
else
local p=win.Position
win.Position=UO(M.floor(M.clamp(p.X.Offset,0,M.max(0,v.X-HD.w*scl))),M.floor(M.clamp(p.Y.Offset,0,M.max(0,v.Y-HD.h*scl))))
end
end
hp(HD.fw,HD.fst,fy)
hp(HD.pw,HD.pst,py)
local p=btn.Position
local nx,ny=clb(p.X.Offset,p.Y.Offset)
btn.Position=UO(M.floor(nx),M.floor(ny))
pcall(fit)
end
asc()
do
local x,y=clb(24*scl,150*scl)
btn.Position=UO(M.floor(x),M.floor(y))
end
local cam=workspace.CurrentCamera
if cam then
cam:GetPropertyChangedSignal("ViewportSize"):Connect(asc)
end
pcall(function()
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(asc)
end)
_G.__CMCleanup=function()
flg=false
inj=false
spf()
ncp=false
snc()
eo.trset(false)
if esp then
sesp()
end
if spd then
sps(false)
end
setAura(false)
JC.set(false)
HD.set(false)
HD.pset(false)
UF.setLow(false)
UF.setAfk(false)
pcall(sbr,false)
if gui and gui.Parent then
gui:Destroy()
end
end
u1()
print("[Cosmo Client] loaded")
