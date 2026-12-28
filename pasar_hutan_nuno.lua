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

local T={
    BG=c3(11,18,32),GLASS=c3(23,38,59),SEC=c3(34,52,77),
    BLUE=c3(69,168,255),LBLUE=c3(139,203,255),VIO=c3(128,103,245),
    TXT=c3(244,247,255),SUB=c3(170,185,208),BDR=c3(255,255,255),
    OK=c3(54,214,154),WRN=c3(242,185,92),ERR=c3(239,98,107),LOCK=c3(166,106,117)
}
local C_ACC,C_GOLD,C_OFF,C_GLASS=T.BLUE,T.TXT,T.SEC,T.GLASS
local TS=game:GetService("TweenService")
local function glass(f,tr,r,bCol,bTr)
    if not f then return end
    f.BackgroundColor3=T.GLASS f.BackgroundTransparency=tr or 0.25
    if r then local uc=f:FindFirstChildOfClass("UICorner")or ins("UICorner",f) uc.CornerRadius=UDim.new(0,r) end
    local st=f:FindFirstChildOfClass("UIStroke")or ins("UIStroke",f)
    st.Color=bCol or T.BDR st.Transparency=bTr or 0.82 st.Thickness=1
end
local function gCard(p,sz,pos,bg,tr,r,bCol,bTr)
    local f=ins("Frame",p)f.Size=sz f.Position=pos or u2(0,0)f.BackgroundColor3=bg or T.SEC f.BackgroundTransparency=tr or 0.35
    ins("UICorner",f).CornerRadius=UDim.new(0,r or 12)
    local s=ins("UIStroke",f)s.Color=bCol or T.BDR s.Transparency=bTr or 0.82 s.Thickness=1
    return f
end
local function gBtn(p,sz,pos,bg,txt,ts,r,tr)
    local b=ins("TextButton",p)b.Size=sz b.Position=pos b.BackgroundColor3=bg or T.SEC b.BackgroundTransparency=tr or 0.25
    b.Text=txt b.TextColor3=T.TXT b.Font=FB b.TextSize=ts or 12 b.AutoButtonColor=false
    ins("UICorner",b).CornerRadius=UDim.new(0,r or 10)
    local s=ins("UIStroke",b)s.Color=T.BDR s.Transparency=0.82 s.Thickness=1
    b.MouseEnter:Connect(function()pcall(function()TS:Create(b,TweenInfo.new(0.15),{BackgroundTransparency=math.max(0.05,(b.BackgroundTransparency or 0.25)-0.12)}):Play()end)end)
    b.MouseLeave:Connect(function()pcall(function()TS:Create(b,TweenInfo.new(0.15),{BackgroundTransparency=tr or 0.25}):Play()end)end)
    return b
end
local function gBadge(p,sz,pos,bg,txt,tCol,ts)
    local f=gCard(p,sz,pos,bg,0.22,10,tCol or T.BDR,0.6)
    local l=ins("TextLabel",f)l.Size=u1(1,0,1,0)l.BackgroundTransparency=1 l.Text=txt l.TextColor3=tCol or T.TXT l.Font=FB l.TextSize=ts or 10
    return f,l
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
    glass(main,0.16,18,T.BDR,0.78)
    main.BackgroundColor3=T.BG
    local tb=main:FindFirstChild("Topbar")
    if tb then
        glass(tb,0.25,14,T.BDR,0.84)
        dragify(tb,main)
        if not tb:FindFirstChild("NunoSub")then
            local sub=ins("TextLabel",tb)sub.Name="NunoSub"sub.Size=u2(160,14)sub.Position=u2(44,24)sub.BackgroundTransparency=1
            sub.Text="Powerful Tools for You"sub.TextColor3=T.SUB sub.Font=FG sub.TextSize=10 sub.TextXAlignment=Enum.TextXAlignment.Left
        end
        if not tb:FindFirstChild("NunoRSBadge")then
            local b=gBadge(tb,u2(68,20),u1(0.5,38,0.5,-10),T.VIO,"RightShift",T.TXT,10)
            b.Name="NunoRSBadge"
        end
    end
    local sb=main:FindFirstChild("Sidebar",true)if sb then glass(sb,0.28,14,T.BDR,0.84)end
end
for _,d in ipairs(ui:GetDescendants())do
    if d:IsA("TextLabel")then
        local tx=d.Text
        if tx:find("PemudaTampan")then d.Text="Nuno Studio  >  v1.0  >" d.TextColor3=T.SUB
        elseif tx=="Pasar Hutan"then d.Text=BRAND d.TextColor3=T.TXT end
    elseif d:IsA("Frame")and d.BackgroundTransparency<0.9 and d.Name~="FloatingBall"and d.Name~="Indicator"and d.Name~="Main"and d.Name~="NunoRSBadge"then
        d.BackgroundColor3=T.SEC d.BackgroundTransparency=0.35
        local st=d:FindFirstChildOfClass("UIStroke")if st then st.Color=T.BDR st.Transparency=0.82 end
    elseif d:IsA("TextButton")and d.BackgroundTransparency<0.9 then
        if d.BackgroundColor3.B>0.5 and d.BackgroundColor3.R<0.4 then d.BackgroundColor3=T.BLUE d.BackgroundTransparency=0.22
        elseif d.BackgroundColor3.R<0.3 then d.BackgroundColor3=T.SEC d.BackgroundTransparency=0.35 end
        local st=d:FindFirstChildOfClass("UIStroke")or ins("UIStroke",d)st.Color=T.BDR st.Transparency=0.84 st.Thickness=1
    end
end
local fb=ui:FindFirstChild("FloatingBall")
if fb then
    local fBtn=fb:FindFirstChildOfClass("ImageButton")
    if fBtn then
        fBtn.BackgroundColor3=T.GLASS fBtn.BackgroundTransparency=0.15 fBtn.Image=LOGO_ID fBtn.ImageTransparency=0 fBtn.ImageColor3=Color3.new(1,1,1) fBtn.ScaleType=Enum.ScaleType.Crop
        local oldM=fBtn:FindFirstChild("NunoMark")if oldM then oldM:Destroy()end
        local st=fBtn:FindFirstChildOfClass("UIStroke")if st then st.Color=T.LBLUE st.Transparency=0.3 st.Thickness=1.8 end
    end
end
if main then
    main.Active=true
    if ui:FindFirstChild("NunoMini")then ui.NunoMini:Destroy()end
    local mini=gCard(ui,u2(215,34),u1(0.5,-107,0,18),T.GLASS,0.18,12,T.BDR,0.75)
    mini.Name="NunoMini"mini.Active=true mini.Visible=false
    dragify(mini,mini)
    local mIco=ins("ImageLabel",mini) mIco.Size=u2(22,22) mIco.Position=u2(7,6) mIco.BackgroundTransparency=1 mIco.Image=LOGO_ID mIco.ScaleType=Enum.ScaleType.Crop
    ins("UICorner",mIco).CornerRadius=UDim.new(1,0)
    local mLbl=ins("TextLabel",mini) mLbl.Size=u1(1,-85,1,0) mLbl.Position=u2(34,0) mLbl.BackgroundTransparency=1
    mLbl.Text="Nuno Studio" mLbl.TextColor3=T.TXT mLbl.Font=FB mLbl.TextSize=12 mLbl.TextXAlignment=Enum.TextXAlignment.Left
    local openB=gBtn(mini,u2(46,24),u1(1,-51,0,5),T.BLUE,"Buka",11,8,0.18)
    openB.Activated:Connect(function()mini.Visible=false main.Visible=true end)
    local tb=main:FindFirstChild("Topbar")
    if tb then
        local miniBtn=gBtn(tb,u2(38,22),u1(1,-76,0.5,-11),T.SEC,"Mini",10,8,0.28)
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
local Poll,Buy,PanenR=getR("ShopPoll"),getR("ShopBuy"),getR("Panen")
local cat=nil
pcall(function()local c=RS:FindFirstChild("PlantCatalog")if c then cat=require(c)end end)
local SEEDS={"BibitKentang","BibitMelati","BibitJagung","BibitCabai","BibitKamboja","BibitTerong","BibitKubis","BibitPaprika","BibitKopi","BibitApel","BibitJeruk","BibitPisang"}
local sel,lockC,reqM={},{},{}
for _,s in ipairs(SEEDS)do sel[s]=false end
local run,maxT,skipL,walkOnly,tot,lv=false,20,true,true,0,1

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
local function norm(s)return tostring(s or ""):gsub("%s*[xX]%s*%d+",""):gsub("%d+",""):gsub("[^%a]",""):lower():gsub("^bibit","")end
local function cntSeed(id)
    local t,totC=norm(id),0
    for _,box in ipairs({LP:FindFirstChild("Backpack"),LP.Character})do
        if box then for _,it in ipairs(box:GetChildren())do if it:IsA("Tool")then
            local a=it:GetAttribute("PlantType")or it:GetAttribute("ItemId")or it:GetAttribute("Id")or it:GetAttribute("Item")
            if(a and norm(a)==t)or norm(it.Name)==t then
                local nv=it:FindFirstChild("Count")or it:FindFirstChild("Qty")or it:FindFirstChild("Amount")
                local c=tonumber(it:GetAttribute("Count"))or tonumber(it:GetAttribute("Qty"))or tonumber(it:GetAttribute("Amount"))or tonumber(it:GetAttribute("Stack"))or(nv and nv:IsA("ValueBase")and tonumber(nv.Value))or tonumber(it.Name:match("%d+"))or 1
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

local fHdr=gCard(page,u1(1,0,0,36),u2(0,0),T.GLASS,0.22,12,T.BDR,0.82)
local fIco=ins("TextLabel",fHdr)fIco.Size=u2(28,28)fIco.Position=u2(8,4)fIco.BackgroundTransparency=1 fIco.Text="🌱"fIco.TextSize=18
local fTit=ins("TextLabel",fHdr)fTit.Size=u1(1,-140,0,18)fTit.Position=u2(40,3)fTit.BackgroundTransparency=1 fTit.Text="Auto Buy Seed"fTit.TextColor3=T.TXT fTit.Font=FB fTit.TextSize=13 fTit.TextXAlignment=Enum.TextXAlignment.Left
local fSub=ins("TextLabel",fHdr)fSub.Size=u1(1,-140,0,13)fSub.Position=u2(40,20)fSub.BackgroundTransparency=1 fSub.Text="Beli benih secara otomatis."fSub.TextColor3=T.SUB fSub.Font=FG fSub.TextSize=10 fSub.TextXAlignment=Enum.TextXAlignment.Left
local stPill,stPillLbl=gBadge(fHdr,u2(96,22),u1(1,-104,0.5,-11),T.SEC,"● Idle",T.SUB,10)

local t1=gBtn(page,u1(0.34,-3,0,26),u2(0,40),T.BLUE,"🛒 Daftar Bibit",11,10,0.18)
local t2=gBtn(page,u1(0.33,-3,0,26),u1(0.34,2,0,40),T.SEC,"⚙ Setting",11,10,0.35)
local t3=gBtn(page,u1(0.33,-2,0,26),u1(0.67,2,0,40),T.SEC,"📄 Log / Error",11,10,0.35)
local statBox=gCard(page,u1(1,0,0,24),u2(0,70),T.SEC,0.35,8,T.BDR,0.85)
local stat=ins("TextLabel",statBox)
stat.Size=u1(1,-14,1,0) stat.Position=u2(7,0) stat.BackgroundTransparency=1
stat.Text="ⓘ Status: OFF | Target Max: 20" stat.TextColor3=T.SUB stat.Font=FG stat.TextSize=10 stat.TextXAlignment=Enum.TextXAlignment.Left stat.TextTruncate=Enum.TextTruncate.AtEnd

local p1=ins("Frame",page)
p1.Size=u1(1,0,1,-136) p1.Position=u2(0,98) p1.BackgroundTransparency=1
local p1Lbl=ins("TextLabel",p1)p1Lbl.Size=u1(0.30,0,0,22)p1Lbl.BackgroundTransparency=1 p1Lbl.Text="🌱 Bibit"p1Lbl.TextColor3=T.TXT p1Lbl.Font=FB p1Lbl.TextSize=11 p1Lbl.TextXAlignment=Enum.TextXAlignment.Left
local allB=gBtn(p1,u1(0.24,-2,0,22),u1(0.30,0,0,0),T.SEC,"Terbuka",10,8,0.3)
local clrB=gBtn(p1,u1(0.23,-2,0,22),u1(0.54,2,0,0),T.SEC,"Kosong",10,8,0.3)
local refB=gBtn(p1,u1(0.23,-2,0,22),u1(0.77,2,0,0),T.BLUE,"🔄 Refresh",10,8,0.22)
local scr=ins("ScrollingFrame",p1)
scr.Size=u1(1,0,1,-26) scr.Position=u2(0,26) scr.BackgroundColor3=T.BG scr.BackgroundTransparency=0.35 scr.BorderSizePixel=0
scr.ScrollBarThickness=4 scr.ScrollBarImageColor3=T.BLUE scr.ScrollingEnabled=true scr.Active=true scr.CanvasSize=u1(0,0,0,0)
ins("UICorner",scr).CornerRadius=UDim.new(0,10)
local scrSt=ins("UIStroke",scr)scrSt.Color=T.BDR scrSt.Transparency=0.86 scrSt.Thickness=1
local lay1=ins("UIListLayout",scr) lay1.Padding=UDim.new(0,4)
lay1:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()scr.CanvasSize=u2(0,lay1.AbsoluteContentSize.Y+12)end)
local pd=ins("UIPadding",scr)pd.PaddingTop=UDim.new(0,5)pd.PaddingLeft=UDim.new(0,5)pd.PaddingRight=UDim.new(0,5)

local p2=ins("ScrollingFrame",page)
p2.Size=u1(1,0,1,-136) p2.Position=u2(0,98) p2.BackgroundColor3=T.BG p2.BackgroundTransparency=0.35 p2.Visible=false
p2.BorderSizePixel=0 p2.ScrollBarThickness=4 p2.ScrollBarImageColor3=T.BLUE p2.ScrollingEnabled=true p2.Active=true p2.CanvasSize=u2(0,230)
ins("UICorner",p2).CornerRadius=UDim.new(0,10)
local p2p=ins("UIPadding",p2)p2p.PaddingTop=UDim.new(0,8)p2p.PaddingLeft=UDim.new(0,10)p2p.PaddingRight=UDim.new(0,10)
local function bindCamLock(f)
    local function lc(on)local cam=workspace.CurrentCamera if cam then cam.CameraType=on and Enum.CameraType.Scriptable or Enum.CameraType.Custom end end
    f.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseWheel then lc(true)end end)
    f.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch then lc(false)end end)
    f.MouseLeave:Connect(function()lc(false)end)
end
bindCamLock(scr)
bindCamLock(p2)
local p3=ins("Frame",page)p3.Size=u1(1,0,1,-136)p3.Position=u2(0,98)p3.BackgroundTransparency=1 p3.Visible=false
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
qBox.Text="20"qBox.TextColor3=Color3.new(1,1,1)qBox.Font=FB qBox.TextSize=13 qBox.ClearTextOnFocus=false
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

local strt=gBtn(page,u1(0.5,-3,0,32),u1(0,0,1,-34),T.SEC,"🛒 START AUTO BUY",11,10,0.2)
local pkgB=gBtn(page,u1(0.5,-3,0,32),u1(0.5,3,1,-34),T.VIO,"🚀 PAKET LENGKAP",11,10,0.18)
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

local ICONS={BibitKentang="🥔",BibitMelati="🌼",BibitJagung="🌽",BibitCabai="🌶️",BibitKamboja="🌸",BibitTerong="🍆",BibitKubis="🥬",BibitPaprika="🫑",BibitKopi="☕",BibitApel="🍎",BibitJeruk="🍊",BibitPisang="🍌"}
local rows={}
refRows=function()
    for id,b in pairs(rows)do
        local own=cntSeed(id)local lk,rl=isLock(id)local nm=id:gsub("^Bibit","Bibit ")
        local ic=ICONS[id]or"🌱"
        local stB=b:FindFirstChildOfClass("UIStroke")
        if lk then
            b.BackgroundColor3=T.LOCK b.BackgroundTransparency=0.65 b.TextColor3=c3(235,180,185)
            if stB then stB.Color=T.LOCK stB.Transparency=0.55 end
            b.Text=string.format("🔒  %s  [LOCK%s] %s (%d)",ic,rl>1 and(" Lv."..rl)or"",nm,own)
        else
            local on=sel[id]
            b.BackgroundColor3=on and T.BLUE or T.SEC b.BackgroundTransparency=on and 0.22 or 0.38
            b.TextColor3=T.TXT
            if stB then stB.Color=on and T.LBLUE or T.BDR stB.Transparency=on and 0.25 or 0.85 end
            b.Text=string.format("%s  %s  [ON] %s (%d/%d)",on and"☑"or"☐",ic,nm,own,maxT)
        end
    end
end
local function mkRow(id)
    if rows[id]then return end
    local b=ins("TextButton",scr)b.Size=u1(1,-4,0,28)b.Font=FB b.TextSize=11 b.TextXAlignment=Enum.TextXAlignment.Left b.AutoButtonColor=false
    ins("UICorner",b).CornerRadius=UDim.new(0,9)ins("UIPadding",b).PaddingLeft=UDim.new(0,10)
    local s=ins("UIStroke",b)s.Color=T.BDR s.Transparency=0.85 s.Thickness=1
    rows[id]=b
    b.MouseButton1Click:Connect(function()if isLock(id)and skipL then return end sel[id]=not sel[id]refRows()end)
end
for _,s in ipairs(SEEDS)do mkRow(s)end refRows()

local function setSubTab(idx)
    p1.Visible=(idx==1)p2.Visible=(idx==2)p3.Visible=(idx==3)
    t1.BackgroundColor3=(idx==1)and T.BLUE or T.SEC t1.BackgroundTransparency=(idx==1)and 0.18 or 0.35
    t2.BackgroundColor3=(idx==2)and T.BLUE or T.SEC t2.BackgroundTransparency=(idx==2)and 0.18 or 0.35
    t3.BackgroundColor3=(idx==3)and T.BLUE or T.SEC t3.BackgroundTransparency=(idx==3)and 0.18 or 0.35
end
local function syncPill()
    if run or pkgOn then
        stPillLbl.Text="⚡ Aktif & Siap ●"stPillLbl.TextColor3=T.OK stPill.BackgroundColor3=c3(20,58,48)
    else
        stPillLbl.Text="● Idle"stPillLbl.TextColor3=T.SUB stPill.BackgroundColor3=T.SEC
    end
end
t1.MouseButton1Click:Connect(function()setSubTab(1)end)
t2.MouseButton1Click:Connect(function()setSubTab(2)end)
t3.MouseButton1Click:Connect(function()setSubTab(3)end)
appB.MouseButton1Click:Connect(function()local n=tonumber(qBox.Text)if n and n>=1 then maxT=math.floor(n)qBox.Text=tostring(maxT)stat.Text="Max diubah ke "..maxT refRows()else qBox.Text=tostring(maxT)end end)
skpB.MouseButton1Click:Connect(function()skipL=not skipL skpB.BackgroundColor3=skipL and C_ACC or C_OFF skpB.Text=skipL and"[ON] Lewati Item Terkunci"or"[OFF] Lewati Item Terkunci"end)
walkB.MouseButton1Click:Connect(function()walkOnly=not walkOnly walkB.BackgroundColor3=walkOnly and C_ACC or C_OFF walkB.Text=walkOnly and"[ON] Jalan Kaki (No Teleport)"or"[OFF] Jalan Kaki (No Teleport)"if getgenv then getgenv().SafeModeActive=walkOnly if walkOnly then getgenv().PH_SafeOwl=false getgenv().GagakOwlMode=false end end end)
allB.MouseButton1Click:Connect(function()for _,s in ipairs(SEEDS)do if not isLock(s)then sel[s]=true end end refRows()end)
clrB.MouseButton1Click:Connect(function()for _,s in ipairs(SEEDS)do sel[s]=false end refRows()end)
local function refreshAll()
    lockC={}
    if Poll then
        local ok,p=pcall(function()return Poll:InvokeServer()end)
        if ok and type(p)=="table"and p.ok then
            lv=tonumber(p.level)or lv
            infL.Text=string.format("Level: %d | Koin: %s\nStok < Target Max (%d) otomatis dibeli.",lv,tostring(p.coins or"?"),maxT)
            if type(p.stock)=="table"then
                for k in pairs(p.stock)do if type(k)=="string"and k:sub(1,5)=="Bibit"and sel[k]==nil then table.insert(SEEDS,k)sel[k]=false mkRow(k)end end
            end
        end
    end
    refRows()
    stat.Text="🔄 Semua data & stok diperbarui (Max: "..maxT..")"
end
refB.MouseButton1Click:Connect(function()task.spawn(refreshAll)end)
strt.MouseButton1Click:Connect(function()
    local n=tonumber(qBox.Text)if n and n>=1 then maxT=math.floor(n)qBox.Text=tostring(maxT)refRows()end
    run=not run strt.Text=run and"🛒 STOP AUTO BUY"or"🛒 START AUTO BUY"strt.BackgroundColor3=run and T.ERR or T.SEC syncPill() if not run then stat.Text="ⓘ Status: OFF | Dibeli: "..tot end
end)
pkgB.MouseButton1Click:Connect(function()
    local n=tonumber(qBox.Text)if n and n>=1 then maxT=math.floor(n)qBox.Text=tostring(maxT)end
    pkgOn=not pkgOn
    pkgB.Text=pkgOn and"🚀 STOP PAKET"or"🚀 PAKET LENGKAP"
    pkgB.BackgroundColor3=pkgOn and T.ERR or T.VIO
    run=pkgOn
    strt.Text=run and"🛒 STOP AUTO BUY"or"🛒 START AUTO BUY"
    strt.BackgroundColor3=run and T.ERR or T.SEC syncPill()
    if pkgOn then
        refreshAll()
        local any=false for _,v in pairs(sel)do if v then any=true break end end
        if not any then for _,s in ipairs(SEEDS)do if not isLock(s)then sel[s]=true end end end
        refRows()
        if getgenv then
            for _,fk in ipairs({"AutoSemuaFarmActive","KepitingFarmActive","GagakFarmActive","DupaFarmActive","KemenyanFarmActive","MelatiFarmActive","JamurFarmActive","PohonFarmActive","BatuFarmActive","AutoAyamActive","AutoSapiActive","AutoBabiActive","AutoGosokBabiActive","AutoKlaimNgepetActive","AutoTuyulLiarActive","AutoRepairActive"})do
                getgenv()[fk]=false
            end
            getgenv().AutoPanenActive=true
            getgenv().AutoTanamActive=true
            getgenv().AutoSiramActive=true
            getgenv().AntiAfkActive=true
        end
        local pickedSeed=false
        pcall(function()
            for _,d in ipairs(ui:GetDescendants())do
                if d:IsA("TextLabel")and d.Text:find("Pilih bibit yang mau ditanam")and d.Parent then
                    local sf=d.Parent:FindFirstChildOfClass("ScrollingFrame")or(d.Parent.Parent and d.Parent.Parent:FindFirstChildOfClass("ScrollingFrame"))
                    if sf then
                        for _,b in ipairs(sf:GetChildren())do
                            if b:IsA("TextButton")then
                                if firesignal then pcall(firesignal,b.MouseButton1Click)pcall(firesignal,b.Activated)end
                                pickedSeed=true break
                            end
                        end
                    end
                elseif d:IsA("TextLabel")and d.Text:sub(1,8)=="Ditanam:"then pickedSeed=true end
            end
        end)
        local hasWater=(LP.Backpack and LP.Backpack:FindFirstChild("PenyiramTanaman"))or(LP.Character and LP.Character:FindFirstChild("PenyiramTanaman"))
        addLog("LOG","PAKET ON | Bibit Kebun:"..(pickedSeed and"OK"or"PILIH MANUAL DI TAB KEBUN").." | Penyiram:"..(hasWater and"OK"or"TIDAK ADA").." | PanenR:"..(PanenR and"OK"or"NIL"))
        stat.Text=pickedSeed and"PAKET ON: Buy + Panen + Tanam + Siram!"or"PAKET ON! Pilih 1 bibit di tab Kebun agar Auto Tanam jalan"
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
        if pkgOn then
            pcall(function()
                local plts=workspace:FindFirstChild("Plot")or workspace:FindFirstChild("Plots")
                if plts then
                    for _,pl in ipairs(plts:GetChildren())do
                        local lh=pl:FindFirstChild("Lahan1")or pl:FindFirstChild("Lahan")
                        local own=(lh and(lh:GetAttribute("Owner")==LP.UserId or lh:GetAttribute("OwnerId")==LP.UserId))or pl:GetAttribute("Owner")==LP.UserId or pl:GetAttribute("OwnerUserId")==LP.UserId or pl.Name:find(tostring(LP.UserId))
                        if own and lh and lh:FindFirstChild("Tanaman")then
                            for _,t in ipairs(lh.Tanaman:GetChildren())do
                                local rdy=(t:GetAttribute("Ready")==true)
                                local pp=t:FindFirstChildWhichIsA("ProximityPrompt",true)
                                local cd=t:FindFirstChildWhichIsA("ClickDetector",true)
                                if rdy or (pp and pp.Enabled) or cd then
                                    if PanenR then pcall(function()PanenR:FireServer(t)end)end
                                    if pp and fireproximityprompt then pcall(fireproximityprompt,pp)end
                                    if cd and fireclickdetector then pcall(fireclickdetector,cd)end
                                    task.wait(0.1)
                                end
                            end
                        end
                    end
                end
            end)
        end
        task.wait(2)
    end
end)
