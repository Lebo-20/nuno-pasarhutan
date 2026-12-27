local ins=Instance.new
local c3,u2,u1=Color3.fromRGB,UDim2.fromOffset,UDim2.new
local FB,FG=Enum.Font.GothamBold,Enum.Font.Gotham
local LOGO_ID="rbxthumb://type=Asset&id=118965414147544&w=150&h=150"
local BRAND="Nuno Studio"
local P=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local LP=P.LocalPlayer
local PG=LP:WaitForChild("PlayerGui")
if PG:FindFirstChild("Nuno_Dashboard")then PG.Nuno_Dashboard:Destroy()end
if PG:FindFirstChild("PH_Dashboard")then PG.PH_Dashboard:Destroy()end
if getgenv then getgenv().SafeModeActive=true getgenv().PH_SafeOwl=false getgenv().GagakOwlMode=false end

local HUB_URL="https://raw.githubusercontent.com/chiandipang-dotcom/new-pasarhutan/refs/heads/main/newpasar.lua"
if not PG:FindFirstChild("PasarHutanUI")then
    local ok,src=pcall(game.HttpGet,game,HUB_URL)
    if ok and type(src)=="string"and#src>100 then
        local fn=loadstring(src)
        if fn then pcall(fn)end
    end
end

local ui=PG:WaitForChild("PasarHutanUI",10)
if not ui then warn("[Nuno] PasarHutanUI gagal dimuat")return end

local C_ACC=c3(56,189,248)
local C_GOLD=c3(225,244,255)
local C_OFF=c3(28,40,56)
local C_GLASS=c3(16,24,36)

local function glass(f,tr)
    if not f then return end
    f.BackgroundColor3=C_GLASS f.BackgroundTransparency=tr or 0.28
    local st=f:FindFirstChildOfClass("UIStroke")
    if st then st.Color=c3(160,215,255) st.Transparency=0.55 st.Thickness=1 end
end

local UIS=game:GetService("UserInputService")
local function dragify(h,t)
    local dr,ds,sp=false,nil,nil
    h.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            dr=true ds=i.Position sp=t.Position
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dr and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then
            local d=i.Position-ds
            t.Position=u1(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=false end
    end)
end

local main=ui:FindFirstChild("Main")
if main then
    glass(main,0.22)
    local st=main:FindFirstChildOfClass("UIStroke")if st then st.Color=c3(140,210,255) st.Transparency=0.35 st.Thickness=1.4 end
    local tb=main:FindFirstChild("Topbar")
    if tb then
        glass(tb,0.35)
        dragify(tb,main)
    end
    local sb=main:FindFirstChild("Sidebar",true)if sb then glass(sb,0.35)end
end
for _,d in ipairs(ui:GetDescendants())do
    if d:IsA("TextLabel")then
        local tx=d.Text
        if tx:find("PemudaTampan")then d.Text="Nuno Studio  |  v1.0  |  RightShift" d.TextColor3=C_ACC
        elseif tx=="Pasar Hutan"then d.Text=BRAND d.TextColor3=C_GOLD end
    elseif d:IsA("Frame")and d.BackgroundTransparency<0.9 and d.Name~="FloatingBall"and d.Name~="Indicator"then
        d.BackgroundColor3=c3(22,34,50) d.BackgroundTransparency=0.32
        local st=d:FindFirstChildOfClass("UIStroke")if st then st.Color=c3(150,210,255) st.Transparency=0.6 end
    elseif d:IsA("TextButton")and d.BackgroundTransparency<0.9 then
        if d.BackgroundColor3.B>0.5 and d.BackgroundColor3.R<0.4 then d.BackgroundColor3=C_ACC d.BackgroundTransparency=0.15
        elseif d.BackgroundColor3.R<0.3 then d.BackgroundColor3=C_OFF d.BackgroundTransparency=0.3 end
    end
end
local fb=ui:FindFirstChild("FloatingBall")
if fb then
    local fBtn=fb:FindFirstChildOfClass("ImageButton")
    if fBtn then
        fBtn.BackgroundColor3=C_GLASS fBtn.BackgroundTransparency=0.15 fBtn.Image=LOGO_ID fBtn.ImageTransparency=0 fBtn.ImageColor3=Color3.new(1,1,1) fBtn.ScaleType=Enum.ScaleType.Crop
        local oldM=fBtn:FindFirstChild("NunoMark")if oldM then oldM:Destroy()end
        local st=fBtn:FindFirstChildOfClass("UIStroke")if st then st.Color=c3(150,220,255) st.Transparency=0.25 st.Thickness=2 end
    end
end
if main then
    main.Active=true
    if ui:FindFirstChild("NunoMini")then ui.NunoMini:Destroy()end
    local mini=ins("Frame",ui) mini.Name="NunoMini" mini.Size=u2(215,34) mini.Position=u1(0.5,-107,0,18)
    mini.BackgroundColor3=C_GLASS mini.BackgroundTransparency=0.22 mini.Active=true mini.Visible=false
    ins("UICorner",mini).CornerRadius=UDim.new(0,10)
    local mSt=ins("UIStroke",mini) mSt.Color=c3(150,220,255) mSt.Transparency=0.3 mSt.Thickness=1.2
    dragify(mini,mini)
    local mIco=ins("ImageLabel",mini) mIco.Size=u2(22,22) mIco.Position=u2(7,6) mIco.BackgroundTransparency=1 mIco.Image=LOGO_ID mIco.ScaleType=Enum.ScaleType.Crop
    ins("UICorner",mIco).CornerRadius=UDim.new(1,0)
    local mLbl=ins("TextLabel",mini) mLbl.Size=u1(1,-85,1,0) mLbl.Position=u2(34,0) mLbl.BackgroundTransparency=1
    mLbl.Text="Nuno Studio" mLbl.TextColor3=C_GOLD mLbl.Font=FB mLbl.TextSize=12 mLbl.TextXAlignment=Enum.TextXAlignment.Left
    local openB=ins("TextButton",mini) openB.Size=u2(46,24) openB.Position=u1(1,-51,0,5) openB.BackgroundColor3=C_ACC openB.BackgroundTransparency=0.15
    openB.Text="Buka" openB.TextColor3=Color3.new(1,1,1) openB.Font=FB openB.TextSize=11
    ins("UICorner",openB).CornerRadius=UDim.new(0,6)
    openB.Activated:Connect(function()mini.Visible=false main.Visible=true end)
    local tb=main:FindFirstChild("Topbar")
    if tb then
        local miniBtn=ins("TextButton",tb) miniBtn.Size=u2(38,22) miniBtn.Position=u1(1,-76,0.5,-11)
        miniBtn.BackgroundColor3=C_OFF miniBtn.BackgroundTransparency=0.25 miniBtn.Text="Mini"
        miniBtn.TextColor3=C_GOLD miniBtn.Font=FB miniBtn.TextSize=10
        ins("UICorner",miniBtn).CornerRadius=UDim.new(0,6)
        miniBtn.Activated:Connect(function()main.Visible=false if fb then fb.Visible=false end mini.Visible=true end)
    end
end

-- Inject Tab Auto Seed ke dalam PasarHutanUI
local tabScroll=ui:FindFirstChild("TabScroll",true)
local safeF=ui:FindFirstChild("SafeFrame",true)
local pageHeader=ui:FindFirstChild("PageHeader",true)
if not(tabScroll and safeF)then warn("[Nuno] Struktur tab tidak ditemukan")return end
local content=safeF.Parent
if content:FindFirstChild("AutoSeedFrame")then content.AutoSeedFrame:Destroy()end
if tabScroll:FindFirstChild("AutoSeedTab")then tabScroll.AutoSeedTab:Destroy()end

local reg=require(RS:WaitForChild("RemoteRegistry"))
local getR=reg.get or reg.cari
local Poll,Buy=getR("ShopPoll"),getR("ShopBuy")
local cat=nil
pcall(function()local c=RS:FindFirstChild("PlantCatalog")if c then cat=require(c)end end)
local SEEDS={"BibitKentang","BibitMelati","BibitJagung","BibitCabai","BibitKamboja","BibitTerong","BibitKubis","BibitPaprika","BibitKopi","BibitApel","BibitJeruk","BibitPisang"}
local sel,lockC,reqM={},{},{}
for _,s in ipairs(SEEDS)do sel[s]=false end
local run,maxT,skipL,walkOnly,tot,lv=false,40,true,true,0,1

local function reqLv(id)
    if reqM[id]then return reqM[id]end
    if cat and type(cat.Plants)=="table"then
        local inf=cat.Plants[id:gsub("^Bibit","")]or cat.Plants[id]
        if type(inf)=="table"then
            local l=tonumber(inf.Level or inf.MinLevel or inf.UnlockLevel or inf.ReqLevel or inf.Lv or inf.LevelReq or inf.SyaratLevel)
            if l then reqM[id]=l return l end
        end
    end
    return 1
end
local function isLock(id)local r=reqLv(id)return(lv<r or lockC[id]==true),r end
local function norm(s)return tostring(s or ""):gsub("%s*[xX]%s*%d+",""):gsub("%s*%(%d+%)",""):gsub("%s*%[%d+%]",""):gsub("%s+",""):lower()end
local function cntSeed(id)
    local t,totC=norm(id),0
    for _,box in ipairs({LP:FindFirstChild("Backpack"),LP.Character})do
        if box then for _,it in ipairs(box:GetChildren())do if it:IsA("Tool")then
            local a=it:GetAttribute("ItemId")or it:GetAttribute("Id")or it:GetAttribute("Item")
            if(a and norm(a)==t)or norm(it.Name)==t then
                local nv=it:FindFirstChild("Count")or it:FindFirstChild("Qty")or it:FindFirstChild("Amount")
                local c=tonumber(it:GetAttribute("Count"))or tonumber(it:GetAttribute("Qty"))or tonumber(it:GetAttribute("Amount"))or tonumber(it:GetAttribute("Stack"))or(nv and nv:IsA("ValueBase")and tonumber(nv.Value))or tonumber(it.Name:match("[xX]%s*(%d+)"))or tonumber(it.Name:match("%((%d+)%)"))or 1
                totC=totC+c
            end
        end end end
    end
    return totC
end
local function mkB(p,sz,pos,bg,txt,ts)
    local b=ins("TextButton",p)b.Size=sz b.Position=pos b.BackgroundColor3=bg b.Text=txt
    b.TextColor3=Color3.new(1,1,1)b.Font=FB b.TextSize=ts or 12
    ins("UICorner",b).CornerRadius=UDim.new(0,7)return b
end

local tabBtn=mkB(tabScroll,u1(1,-4,0,30),u1(0,0,0,0),C_OFF,"  Auto Seed",12)
tabBtn.Name="AutoSeedTab" tabBtn.LayoutOrder=0 tabBtn.TextXAlignment=Enum.TextXAlignment.Left
tabBtn.TextColor3=C_GOLD

local page=ins("Frame",content)
page.Name="AutoSeedFrame" page.Size=safeF.Size page.Position=safeF.Position
page.BackgroundTransparency=1 page.Visible=false

local t1=mkB(page,u1(0.34,-3,0,26),u1(0,0,0,0),C_ACC,"Daftar Bibit",11)
local t2=mkB(page,u1(0.33,-3,0,26),u1(0.34,2,0,0),C_OFF,"Setting",11)
local t3=mkB(page,u1(0.33,-2,0,26),u1(0.67,2,0,0),C_OFF,"Log / Error",11)
local stat=ins("TextLabel",page)
stat.Size=u1(1,0,0,30) stat.Position=u2(0,32) stat.BackgroundColor3=c3(22,34,50) stat.BackgroundTransparency=0.3
stat.Text="Status: OFF | Target Max: 40" stat.TextColor3=C_GOLD stat.Font=FG stat.TextSize=11 stat.TextWrapped=true
ins("UICorner",stat).CornerRadius=UDim.new(0,6)

local p1=ins("Frame",page)
p1.Size=u1(1,0,1,-108) p1.Position=u2(0,68) p1.BackgroundTransparency=1
local allB=mkB(p1,u1(0.5,-3,0,24),u1(0,0,0,0),C_OFF,"Pilih Terbuka",11)
local clrB=mkB(p1,u1(0.5,-3,0,24),u1(0.5,3,0,0),C_OFF,"Kosongkan",11)
local scr=ins("ScrollingFrame",p1)
scr.Size=u1(1,0,1,-28) scr.Position=u2(0,28) scr.BackgroundColor3=c3(18,28,42) scr.BackgroundTransparency=0.35 scr.BorderSizePixel=0
scr.ScrollBarThickness=4 scr.ScrollingEnabled=true scr.Active=true scr.CanvasSize=u1(0,0,0,0)
ins("UICorner",scr).CornerRadius=UDim.new(0,6) local lay1=ins("UIListLayout",scr) lay1.Padding=UDim.new(0,4)
lay1:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()scr.CanvasSize=u2(0,lay1.AbsoluteContentSize.Y+12)end)
local pd=ins("UIPadding",scr)pd.PaddingTop=UDim.new(0,5)pd.PaddingLeft=UDim.new(0,5)pd.PaddingRight=UDim.new(0,5)

local p2=ins("ScrollingFrame",page)
p2.Size=u1(1,0,1,-108) p2.Position=u2(0,68) p2.BackgroundColor3=c3(18,28,42) p2.BackgroundTransparency=0.35 p2.Visible=false
p2.BorderSizePixel=0 p2.ScrollBarThickness=4 p2.ScrollingEnabled=true p2.Active=true p2.CanvasSize=u2(0,230)
ins("UICorner",p2).CornerRadius=UDim.new(0,6)
local p2p=ins("UIPadding",p2)p2p.PaddingTop=UDim.new(0,8)p2p.PaddingLeft=UDim.new(0,10)p2p.PaddingRight=UDim.new(0,10)
local function bindCamLock(f)
    local function lc(on)local cam=workspace.CurrentCamera if cam then cam.CameraType=on and Enum.CameraType.Scriptable or Enum.CameraType.Custom end end
    f.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseWheel then lc(true)end end)
    f.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch then lc(false)end end)
    f.MouseLeave:Connect(function()lc(false)end)
end
bindCamLock(scr)
bindCamLock(p2)
local p3=ins("Frame",page)p3.Size=u1(1,0,1,-108)p3.Position=u2(0,68)p3.BackgroundTransparency=1 p3.Visible=false
local cpLogB=mkB(p3,u1(0.5,-3,0,24),u1(0,0,0,0),c3(30,75,110),"Copy Log",11)
local clLogB=mkB(p3,u1(0.5,-3,0,24),u1(0.5,3,0,0),C_OFF,"Bersihkan",11)
local scr3=ins("ScrollingFrame",p3)
scr3.Size=u1(1,0,1,-28)scr3.Position=u2(0,28)scr3.BackgroundColor3=c3(18,28,42)scr3.BackgroundTransparency=0.35 scr3.BorderSizePixel=0
scr3.ScrollBarThickness=4 scr3.ScrollingEnabled=true scr3.Active=true scr3.CanvasSize=u1(0,0,0,0)
ins("UICorner",scr3).CornerRadius=UDim.new(0,6)local lay3=ins("UIListLayout",scr3)lay3.Padding=UDim.new(0,3)
lay3:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()scr3.CanvasSize=u2(0,lay3.AbsoluteContentSize.Y+10)end)
local pd3=ins("UIPadding",scr3)pd3.PaddingTop=UDim.new(0,5)pd3.PaddingLeft=UDim.new(0,6)pd3.PaddingRight=UDim.new(0,6)
bindCamLock(scr3)
local logBuf,errCnt={},0
local function copyTxt(s)
    local fn=setclipboard or toclipboard or set_clipboard or(Clipboard and Clipboard.set)
    if fn then return pcall(fn,s) end
    return false
end
local function addLog(lvT,msg)
    local line=string.format("[%s][%s] %s",os.date("%H:%M:%S"),lvT,tostring(msg))
    table.insert(logBuf,line)
    if lvT=="ERR"then errCnt=errCnt+1 t3.Text="Log ("..errCnt.." Err)"end
    if #logBuf>500 then table.remove(logBuf,1)local f=scr3:FindFirstChildOfClass("TextButton")if f then f:Destroy()end end
    local lb=ins("TextButton",scr3)lb.Size=u1(1,-4,0,0)lb.AutomaticSize=Enum.AutomaticSize.Y lb.BackgroundTransparency=1
    lb.Text=line lb.Font=FG lb.TextSize=10 lb.TextWrapped=true lb.TextXAlignment=Enum.TextXAlignment.Left
    lb.TextColor3=(lvT=="ERR"and c3(255,120,120))or(lvT=="WRN"and c3(255,205,100))or c3(175,220,255)
    lb.MouseButton1Click:Connect(function()if copyTxt(line)then stat.Text="1 baris log disalin!"end end)
end
cpLogB.MouseButton1Click:Connect(function()
    local all=table.concat(logBuf,"\n")
    if copyTxt(all)then stat.Text="Semua log disalin ("..#logBuf.." baris)!"
    else stat.Text="Executor tidak mendukung clipboard"end
end)
clLogB.MouseButton1Click:Connect(function()logBuf={}errCnt=0 t3.Text="Log / Error"for _,c in ipairs(scr3:GetChildren())do if c:IsA("TextButton")then c:Destroy()end end end)
pcall(function()
    local LS=game:GetService("LogService")
    for _,h in ipairs(LS:GetLogHistory())do
        local lvH=(h.messageType==Enum.MessageType.MessageError and"ERR")or(h.messageType==Enum.MessageType.MessageWarning and"WRN")or"LOG"
        addLog(lvH,h.message)
    end
    LS.MessageOut:Connect(function(msg,tp)
        if not ui.Parent then return end
        if tp==Enum.MessageType.MessageError then addLog("ERR",msg)
        elseif tp==Enum.MessageType.MessageWarning then addLog("WRN",msg)
        else addLog("LOG",msg)end
    end)
end)
pcall(function()
    local SC=game:GetService("ScriptContext")
    SC.Error:Connect(function(msg,trace,scrObj)
        if not ui.Parent then return end
        local sn=scrObj and scrObj:GetFullName()or"?"
        addLog("ERR",sn..": "..tostring(msg)..(trace and(" | "..tostring(trace))or""))
    end)
end)
addLog("LOG","Detektor Error & Log aktif!")
local sLbl=ins("TextLabel",p2)sLbl.Size=u1(1,0,0,18)sLbl.BackgroundTransparency=1 sLbl.Text="Target Max Seed per Item:"
sLbl.TextColor3=C_GOLD sLbl.Font=FB sLbl.TextSize=12 sLbl.TextXAlignment=Enum.TextXAlignment.Left
local qBox=ins("TextBox",p2)qBox.Size=u1(0.65,-4,0,28)qBox.Position=u2(0,22)qBox.BackgroundColor3=c3(26,40,58) qBox.BackgroundTransparency=0.2
qBox.Text="40"qBox.TextColor3=Color3.new(1,1,1)qBox.Font=FB qBox.TextSize=13 qBox.ClearTextOnFocus=false
ins("UICorner",qBox).CornerRadius=UDim.new(0,6)
local refRows
local appB=mkB(p2,u1(0.35,-2,0,28),u1(0.65,2,0,22),C_ACC,"Terapkan",12)
for idx,v in ipairs({20,40,80,100})do
    local pb=mkB(p2,u1(0.25,-4,0,24),u1((idx-1)*0.25,2,0,56),C_OFF,tostring(v),11)
    pb.MouseButton1Click:Connect(function()maxT=v qBox.Text=tostring(v)stat.Text="Max diubah ke "..maxT refRows()end)
end
local skpB=mkB(p2,u1(1,0,0,26),u2(0,86),C_ACC,"[ON] Lewati Item Terkunci",11)
local walkB=mkB(p2,u1(1,0,0,26),u2(0,116),C_ACC,"[ON] Jalan Kaki (No Teleport)",11)
local infL=ins("TextLabel",p2)infL.Size=u1(1,0,0,50)infL.Position=u2(0,148)infL.BackgroundTransparency=1
infL.Text="Level: 1 | Koin: -\nStok < Target Max otomatis dibeli."
infL.TextColor3=c3(175,205,200)infL.Font=FG infL.TextSize=11 infL.TextWrapped=true infL.TextXAlignment=Enum.TextXAlignment.Left

local strt=mkB(page,u1(0.5,-3,0,32),u1(0,0,1,-34),C_ACC,"START AUTO BUY",12)
local pkgB=mkB(page,u1(0.5,-3,0,32),u1(0.5,3,1,-34),c3(34,150,105),"PAKET LENGKAP",12)
local pkgOn=false

-- Integrasi pindah tab
tabBtn.MouseButton1Click:Connect(function()
    for _,ch in ipairs(content:GetChildren())do
        if ch:IsA("Frame")and ch.Name:find("Frame")then ch.Visible=(ch==page)end
    end
    if pageHeader then local t=pageHeader:FindFirstChild("Title")if t then t.Text="Auto Buy Seed"end end
    tabBtn.BackgroundColor3=C_ACC tabBtn.TextColor3=c3(10,20,16)
end)
for _,ch in ipairs(tabScroll:GetChildren())do
    if ch~=tabBtn and ch:IsA("TextButton")then
        ch.MouseButton1Click:Connect(function()page.Visible=false tabBtn.BackgroundColor3=C_OFF tabBtn.TextColor3=C_GOLD end)
    end
end

local rows={}
refRows=function()
    for id,b in pairs(rows)do
        local own=cntSeed(id)local lk,rl=isLock(id)local nm=id:gsub("^Bibit","Bibit ")
        if lk then
            b.BackgroundColor3=c3(52,30,36)b.TextColor3=c3(215,130,138)
            b.Text=string.format("[LOCK%s] %s (%d)",rl>1 and(" Lv."..rl)or"",nm,own)
        else
            local on=sel[id]
            b.BackgroundColor3=on and C_ACC or c3(28,38,42)
            b.TextColor3=on and c3(10,20,16)or c3(225,240,235)
            b.Text=string.format("%s %s (%d/%d)",on and"[ON]"or"[  ]",nm,own,maxT)
        end
    end
end
local function mkRow(id)
    if rows[id]then return end
    local b=ins("TextButton",scr)b.Size=u1(1,-4,0,26)b.Font=FB b.TextSize=11 b.TextXAlignment=Enum.TextXAlignment.Left
    ins("UICorner",b).CornerRadius=UDim.new(0,6)ins("UIPadding",b).PaddingLeft=UDim.new(0,8)
    rows[id]=b
    b.MouseButton1Click:Connect(function()if isLock(id)and skipL then return end sel[id]=not sel[id]refRows()end)
end
for _,s in ipairs(SEEDS)do mkRow(s)end refRows()

local function setSubTab(idx)
    p1.Visible=(idx==1)p2.Visible=(idx==2)p3.Visible=(idx==3)
    t1.BackgroundColor3=(idx==1)and C_ACC or C_OFF
    t2.BackgroundColor3=(idx==2)and C_ACC or C_OFF
    t3.BackgroundColor3=(idx==3)and C_ACC or C_OFF
end
t1.MouseButton1Click:Connect(function()setSubTab(1)end)
t2.MouseButton1Click:Connect(function()setSubTab(2)end)
t3.MouseButton1Click:Connect(function()setSubTab(3)end)
appB.MouseButton1Click:Connect(function()local n=tonumber(qBox.Text)if n and n>=1 then maxT=math.floor(n)qBox.Text=tostring(maxT)stat.Text="Max diubah ke "..maxT refRows()else qBox.Text=tostring(maxT)end end)
skpB.MouseButton1Click:Connect(function()skipL=not skipL skpB.BackgroundColor3=skipL and C_ACC or C_OFF skpB.Text=skipL and"[ON] Lewati Item Terkunci"or"[OFF] Lewati Item Terkunci"end)
walkB.MouseButton1Click:Connect(function()walkOnly=not walkOnly walkB.BackgroundColor3=walkOnly and C_ACC or C_OFF walkB.Text=walkOnly and"[ON] Jalan Kaki (No Teleport)"or"[OFF] Jalan Kaki (No Teleport)"if getgenv then getgenv().SafeModeActive=walkOnly if walkOnly then getgenv().PH_SafeOwl=false getgenv().GagakOwlMode=false end end end)
allB.MouseButton1Click:Connect(function()for _,s in ipairs(SEEDS)do if not isLock(s)then sel[s]=true end end refRows()end)
clrB.MouseButton1Click:Connect(function()for _,s in ipairs(SEEDS)do sel[s]=false end refRows()end)
strt.MouseButton1Click:Connect(function()
    local n=tonumber(qBox.Text)if n and n>=1 then maxT=math.floor(n)qBox.Text=tostring(maxT)refRows()end
    run=not run strt.Text=run and"STOP AUTO BUY"or"START AUTO BUY"strt.BackgroundColor3=run and c3(190,65,65)or C_ACC if not run then stat.Text="Status: OFF | Dibeli: "..tot end
end)
pkgB.MouseButton1Click:Connect(function()
    local n=tonumber(qBox.Text)if n and n>=1 then maxT=math.floor(n)qBox.Text=tostring(maxT)end
    pkgOn=not pkgOn
    pkgB.Text=pkgOn and"STOP PAKET"or"PAKET LENGKAP"
    pkgB.BackgroundColor3=pkgOn and c3(190,65,65)or c3(34,150,105)
    run=pkgOn
    strt.Text=run and"STOP AUTO BUY"or"START AUTO BUY"
    strt.BackgroundColor3=run and c3(190,65,65)or C_ACC
    if pkgOn then
        local any=false for _,v in pairs(sel)do if v then any=true break end end
        if not any then for _,s in ipairs(SEEDS)do if not isLock(s)then sel[s]=true end end end
        refRows()
        if getgenv then
            getgenv().AutoTanamActive=true
            getgenv().AutoSiramActive=true
            getgenv().AutoPanenActive=true
            getgenv().AntiAfkActive=true
        end
        if firesignal then
            pcall(function()
                for _,d in ipairs(ui:GetDescendants())do
                    if d:IsA("TextLabel")and d.Text=="Pilih bibit yang mau ditanam:"and d.Parent then
                        local sf=d.Parent:FindFirstChildOfClass("ScrollingFrame")
                        if sf then
                            for _,b in ipairs(sf:GetChildren())do
                                if b:IsA("TextButton")then firesignal(b.MouseButton1Click)break end
                            end
                        end
                    end
                end
            end)
        end
        stat.Text="PAKET ON: Buy Seed + Tanam + Siram + Panen!"
    else
        if getgenv then
            getgenv().AutoTanamActive=false
            getgenv().AutoSiramActive=false
            getgenv().AutoPanenActive=false
        end
        stat.Text="Paket dimatikan | Dibeli: "..tot
    end
end)

task.spawn(function()
    while ui.Parent do
        if Poll and Buy then
            local ok,p=pcall(function()return Poll:InvokeServer()end)
            if ok and type(p)=="table"and p.ok then
                local nl=tonumber(p.level)or lv
                if nl~=lv then lv=nl lockC={}end
                infL.Text=string.format("Level: %d | Koin: %s\nStok < Target Max (%d) otomatis dibeli.",lv,tostring(p.coins or"?"),maxT)
                if type(p.stock)=="table"then
                    for k in pairs(p.stock)do if type(k)=="string"and k:sub(1,5)=="Bibit"and sel[k]==nil then table.insert(SEEDS,k)sel[k]=false mkRow(k)end end
                end
                refRows()
                if run and type(p.stock)=="table"then
                    local bAny=false
                    for _,id in ipairs(SEEDS)do
                        if not run then break end
                        local lk=isLock(id)
                        if sel[id]and not(skipL and lk)then
                            local own=cntSeed(id)local need=maxT-own local stk=tonumber(p.stock[id])or 0
                            if(need>=5 or(own==0 and maxT>0))and stk>0 then
                                local pk=math.min(stk,math.max(1,math.floor(need/5)))
                                local okB,rb=pcall(function()return Buy:InvokeServer(id,pk)end)
                                if(not okB or type(rb)~="table"or not rb.ok)and pk>1 then
                                    pk=1
                                    okB,rb=pcall(function()return Buy:InvokeServer(id,1)end)
                                end
                                if okB and type(rb)=="table"then
                                    if rb.ok then
                                        local g=(tonumber(rb.qty)or pk)*5 tot=tot+g bAny=true refRows()
                                        stat.Text=string.format("Beli %s (+%d) | Koin: %s | Total: %d",id,g,tostring(rb.coins or"?"),tot)task.wait(0.25)
                                    else
                                        local rawM=tostring(rb.msg or rb.message or rb.error or rb.reason or"ditolak")
                                        local m=rawM:lower()
                                        if m:find("level")or m:find("lv")or m:find("kunci")or m:find("buka")then lockC[id]=true sel[id]=false refRows()end
                                        stat.Text=string.format("%s: %s",id,rawM)
                                    end
                                end
                            end
                        end
                    end
                    if run and not bAny then stat.Text=string.format("Stok aman / restock %ss | Koin: %s | Total: %d",tostring(p.restockIn or"?"),tostring(p.coins or"?"),tot)end
                end
            elseif run then stat.Text="Gagal membaca ShopPoll..."end
        end
        task.wait(2)
    end
end)
