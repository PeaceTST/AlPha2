; ************************************
; AlPha2 v2.04 by Peace^TST
; 08.04.2026 12:03
; Purebasic v5.72 - v6.30 (x86-x64)
; https://testaware.wordpress.com
; ************************************

EnableExplicit

#ID$			=	"2.04"
#ID_NAME$	=	"AlPha2"
#ID_TITLE$	=	#ID_NAME$	+	" v"	+	#ID$

CompilerIf	Defined(PB_Compiler_32Bit,#PB_Constant)	=	0
	#PB_Compiler_32Bit	=	Bool(#PB_Compiler_Processor = #PB_Processor_x86)
CompilerEndIf
CompilerIf	Defined(PB_Compiler_64Bit,#PB_Constant)	=	0
	#PB_Compiler_64Bit	=	Bool(#PB_Compiler_Processor = #PB_Processor_x64)
CompilerEndIf

CompilerIf	#PB_Compiler_32Bit
	#XP$	=	" (x86)"
CompilerElse
	#XP$	=	" (x64)"
CompilerEndIf

CompilerIf	Defined(PB_ListIcon_ColumnAlignment,#PB_Constant)	=	0
	#PB_ListIcon_ColumnAlignment	=	5
CompilerEndIf
CompilerIf	Defined(PB_ListIcon_Center,#PB_Constant)	=	0
	#PB_ListIcon_Center	=	2
CompilerEndIf
CompilerIf	Defined(PB_ListIcon_Left,#PB_Constant)	=	0
	#PB_ListIcon_Left	=	0
CompilerEndIf
CompilerIf	Defined(PB_ListIcon_ClickedColumn,#PB_Constant)	=	0
	#PB_ListIcon_ClickedColumn	=	4
CompilerEndIf
CompilerIf	Defined(PB_EventType_ColumnClick,#PB_Constant)	=	0
	#PB_EventType_ColumnClick	=	8
CompilerEndIf
CompilerIf	Defined(PB_Round_Up,#PB_Constant)	=	0
	#PB_Round_Up	=	1
CompilerEndIf
CompilerIf	Defined(PB_Compiler_64Bit,#PB_Constant)	=	0
	#PB_Compiler_64Bit	=	0
CompilerEndIf
CompilerIf	Defined(PB_Compiler_32Bit,#PB_Constant)	=	0
	#PB_Compiler_32Bit	=	1
CompilerEndIf
CompilerIf	Defined(PB_Image_TransparentBlack,#PB_Constant)	=	0
	#PB_Image_TransparentBlack	=	0
CompilerEndIf

UseTGAImageDecoder()
UseGIFImageDecoder()
UseJPEG2000ImageDecoder()
;UsePNGImageDecoder()	; 69 KB incorrect alpha?
;UseJPEGImageDecoder()	; 136 KB
;UseTIFFImageDecoder()	; 353 KB

UsePNGImageEncoder()
UseJPEGImageEncoder()

Macro	M_RED(RGB)		:	((RGB)&$FF)							:	EndMacro
Macro	M_GREEN(RGB)	:	(((RGB)>>8)&$FF)					:	EndMacro
Macro	M_BLUE(RGB)		:	(((RGB)>>16)&$FF)					:	EndMacro
Macro	M_ALPHA(RGB)	:	(((RGB)>>24)&$FF)					:	EndMacro
Macro	M_IsALPHA(RGB)	:	((RGB)&$FF000000)					:	EndMacro
Macro	M_RGB(R,G,B)	:	((B)<<16|(G)<<8|(R))				:	EndMacro
Macro	M_RGBA(R,G,B,A):	((A)<<24|(B)<<16|(G)<<8|(R))	:	EndMacro
Macro	M_BGRA(B,G,R,A):	((A)<<24|(R)<<16|(G)<<8|(B))	:	EndMacro

Macro	ID_MAGIC(a,b,c,d)	:	((a)|(b<<8)|(c<<16)|(d<<24))	:	EndMacro

Macro	I_TOOL(TEXT)	:	StatusBarText(0, 0, TEXT, #PB_StatusBar_Center)	:	EndMacro
Macro	I_INFO(TEXT)	:	StatusBarText(0, 1, TEXT)	:	EndMacro
Macro	I_STATE(TEXT)	:	StatusBarText(0, 2, TEXT, #PB_StatusBar_Center)	:	EndMacro

#WIN_W	=	492	+	24
#WIN_H	=	292	+	18

#X	=	4
#Y	=	4
#GW	=	28	; gadgetwidth
#GH	=	22	; gadgetheight
#SW	=	2 * #GW	; Spingadgetwidth
#XW	=	8	; step between gadgets

#P_W	=	#WIN_W	-	#X	-	2
#P_H	=	#WIN_H	-	2 * #Y	-	21

#ID_XOR	=	ID_MAGIC('X','O','R','!')
#ID_GIF	=	ID_MAGIC('G','I','F','8')
#ID_ICO	=	ID_MAGIC(0, 0, 1, 0)

#DATE_MASK$	=	"%dd.%mm.%yyyy %hh:%ii:%ss"

#I_TEMP	=	10	; temp. image
#I_MAIN	=	20	; main image
#I_ANIM	=	30
#I_SHEET	=	31
#I_SHADOW=	40
#I_WORK	=	50

#S_RAS	=	8	; Raster transparent back

#S_CLIP	=	56.0	; Clipboard w/h

#K_EXIT	=	#VK_Q	; Default key to abort
#T_CLOSE	=	60	*	60	; Seconds to autoclose image
#E_LOOP	=	9			; Encode-Loop (8Bit)

#MAX_PWTIME	=	1	*	60	*	60

#RGB_LIST	=	$F5F5F5
#RGB_EDIT	=	$C5F8F8
#RGB_ALERT	=	$0000F5
#RGB_LINK	=	$F00000
#RGB_ANIM	=	$009000

#C_DELETE$	=	"✘"	; "⛒"
#C_STAR$		=	"★"	; "★☆"
#C_SHOW$		=	"▶"
#C_OPEN$		=	"🖿"	;"📂"
#C_CLIP$		=	"☁"	;"☁"
#C_EDIT$		=	"🖉"
#C_LOCK$		=	"🔒"
#C_KEY$		=	"🔑"
#C_SAVE$		=	"🖫"	;"💾"
#C_COPY$		=	"⧉"
#C_SHEET$	=	"🎞"
#C_FRAME$	=	"▦"	;"⊞"
#C_LOOK$		=	"👁"
#C_NUMBER$	=	"№"
#C_PATH$		=	"📂"	;"🗁"

#Panel_Top$			=	"Favorites"
#Panel_Tools$		=	"Tools"
#Panel_Color$		=	"Color"
#Panel_Anim$		=	"Anim"
#Panel_Password$	=	"Protect"
#Panel_Keys$		=	"Keys"
#Panel_Formats$	=	"Formats"
#Panel_Prefs$		=	"Setup"
#Panel_About$		=	"About"

Enumeration	; #Windows
	#W_IMAGE
	#W_MAIN
EndEnumeration
Enumeration	; #MenuID
	#MNU_SHOW
	#MNU_ANIM
	#MNU_SIZE
EndEnumeration
Enumeration	; #Gadgets
	#G_PANEL

	#G_REMOVE
	#G_OPEN
	#G_FILE
	#G_SHOW
	#G_CLIPBOARD
	#G_PASTE
	#G_PATH

	#G_IsOff

	#Gadget_Start	; Disable start

	#G_IsZoom	:	#G_DefZoom
	#G_IsAngle	:	#G_DefAngle
	#G_IsAlpha	:	#G_DefAlpha
	#G_IsFlip	:	#G_DefFlipMode
	#G_IsPale	:	#G_DefPale	:	#G_DefPaleMode
	#G_IsShine	:	#G_DefShine	:	#G_DefShineMode
	#G_IsContrast	:	#G_DefContrast

	#G_IsGhost	:	#G_DefGhost	:	#G_IsGhostC	:	#G_IsGhostL	:	#G_IsGhostR	:	#G_IsGhostT	:	#G_IsGhostB
	#G_IsCrop	:	#G_IsCropL	:	#G_DefCropL	:	#G_IsCropR	:	#G_DefCropR	:	#G_IsCropT	:	#G_DefCropT	:	#G_IsCropB	:	#G_DefCropB
	#G_IsForm	:	#G_DefFormMode
	#G_IsBorder	:	#G_DefBorder	:	#G_DefBorderRGB
	#G_IsCut		:	#G_DefCutMode	:	#G_DefCutRGB
	#G_IsShadow	:	#G_DefShadow	:	#G_IsShadowX	:	#G_DefShadowX	:	#G_IsShadowY	:	#G_DefShadowY	:	#G_DefShadowLumen	:	#G_TxtLumen

	#G_IsClear	:	#G_DefClearRGB	:	#G_DefClearRange
	#G_IsColor	:	#G_DefColor	:	#G_DefColorRGB
	#G_IsGrey	:	#G_DefGreyMode
	#G_IsFalse	:	#G_DefFalseMode
	#G_IsInvert	:	#G_DefInvertMode
	#G_IsSwap	:	#G_DefSwapMode
	#G_IsEncode	:	#G_IsFloyd	:	#G_DefEncodeMode
	#G_IsShift	:	#G_IsSM0	:	#G_IsSM1	:	#G_IsSM2	:	#G_IsSM3	:	#G_IsSM4	:	#G_IsSM5	:	#G_IsSM6

	#G_IsFilter	:	#G_DefFilterMode

	#G_IsAnimFrame	:	#G_DefAnimFrame	:	#G_IsAnimDelay	:	#G_DefAnimDelay	:	#G_IsAnimStart	:	#G_DefAnimStart	:	#G_IsAnimNumb	:	#G_DefAnimNumb	: #G_IsAnimLoop

	#Gadget_End	; Disable end

	#G_FrameAera
	#G_FrameImage
	#G_FrameID
	#G_FrameShow
	#G_FramePreview
	#G_FrameSave
	#G_FrameCopy
	#G_FrameClear
	#G_FrameSize	:	#G_FrameBorder	:	#G_FrameNumber
	#G_FrameX

	#G_ImageInfo

	#G_TopList
	#G_TopFile
	#G_TopTitle
	#G_TopShow
	#G_TopCopy
	#G_TopRemove
	#G_TopRename
	#G_TopPath
	#G_TopInfo

	#G_PrefsList

	#G_IsPass	:	#G_Password	:	#G_PassClear
	#G_PassEncrypt
	#G_PassDecrypt
	#G_PassClip
	#G_PassInfo

	#G_IsPWFreeAuto
	#G_IsPWSaveJPG
	#G_IsPWTime
	#G_IsPWRestore	:	#G_PWRestoreText

	#G_PrefsSave
	#G_PrefsLoad
	#G_PrefsDefault

	#G_KeyList
	#G_FmtList

	#G_AboutLogo
	#G_AboutInfo
EndEnumeration
Enumeration	; #Panel
	#Panel_Top
	#Panel_Tools
	#Panel_Color
	#Panel_Anim
	#Panel_Password
	#Panel_Keys
	#Panel_Formats
	#Panel_Prefs
	#Panel_About
EndEnumeration
Enumeration	; #MenuOptions
	#M_FlipH
	#M_FlipV

	#M_AngleL1
	#M_AngleL2
	#M_AngleL3
	#M_AngleL4
	#M_AngleL5
	#M_AngleL6
	#M_Angle0
	#M_AngleH1
	#M_AngleH2
	#M_AngleH3
	#M_AngleH4
	#M_AngleH5
	#M_AngleH6

	#M_SizeH1
	#M_SizeH2
	#M_SizeH3
	#M_SizeH4
	#M_SizeH5
	#M_SizeH6
	#M_Size0
	#M_SizeL1
	#M_SizeL2
	#M_SizeL3
	#M_SizeL4
	#M_SizeL5
	#M_SizeL6

	#M_AlphaL1
	#M_AlphaL2
	#M_AlphaL3
	#M_Alpha0
	#M_AlphaH1
	#M_AlphaH2
	#M_AlphaH3

	#M_PingPong

	#M_Pause
	#M_Clear
	#M_Gray

	#M_Top
	#M_Copy
	#M_SavePNG

	#M_Reset

	#M_Time
	#M_Quit
EndEnumeration
Enumeration	; TopListIcon ★
	#TL_ID
	#TL_TITLE
	#TL_FORMAT
	#TL_SIZE
	#TL_ZOOM
	#TL_ANGLE
	#TL_FLIP
	#TL_FORM
	#TL_CROP
	#TL_CUT
	#TL_FRAME	; Anim
	#TL_DELAY
	#TL_START
	#TL_NUMB
	#TL_LOOP
	#TL_ALPHA
	#TL_CLEAR
	#TL_COLOR
	#TL_PALE
	#TL_SHINE
	#TL_CONTRAST
	#TL_FALSE
	#TL_GREY
	#TL_INVERT
	#TL_FILTER
	#TL_GHOST
	#TL_SHADOW
	#TL_BORDER
	#TL_POSITION
	#TL_ADDED
	#TL_ACCESS
	#TL_COUNT	; last
EndEnumeration
Enumeration	; PrefsListIcon
	#PL_AUTO		; Show image when open
	#PL_LIMIT	; Limitsize w/h
	#PL_RAW
	#PL_SHADOW
	#PL_ALIAS	; TransparentBlack
	#PL_ALPHA	; No alpha
	#PL_ESC
	#PL_HIDE
	#PL_TOP		; Topmost
	#PL_CLOSE	; #T_CLOSE 60 * 60 sec. autoclose
	#PL_BLINK
	#PL_INFO
	#PL_POS
	#PL_RECENT
	#PL_EXIST
	#PL_CLEAR	; Clipboard
	#PL_SAVE		; Last enum!
EndEnumeration
Enumeration	; Font
	#FNT_DEFAULT
	#FNT_INFO
EndEnumeration

EnumerationBinary	; Flags
	#Flag_Unpack
	#Flag_DeCrypt
	#Flag_FlipX
	#Flag_FlipY
EndEnumeration
EnumerationBinary
	#Flag_Ghost		; 1=On(0)
	#Flag_GhostC	; 2=Contour(1)
	#Flag_GhostL	; 4=L(2)
	#Flag_GhostR	; 8=R(3)
	#Flag_GhostT	; 16=T(4)
	#Flag_GhostB	; 32=B(5)
EndEnumeration

Structure	RS_Top	; Favorites
	File$
	Format$
	Title$

	;IsAlpha.i
	DefAlpha.i

	IsBorder.i
	DefBorder.i
	DefBorderRGB.l

	DefAngle.i

	DefAnimDelay.i
	DefAnimFrame.i
	DefAnimNumb.i
	DefAnimStart.i
	IsAnimLoop.i

	IsClear.i
	DefClearRGB.l
	DefClearRange.l

	DefColorRGB.l
	DefContrast.i

	IsCrop.i
	DefCropB.i
	DefCropL.i
	DefCropR.i
	DefCropT.i

	IsShadow.i
	DefShadow.i
	DefShadowLumen.i
	DefShadowX.i
	DefShadowY.i

	IsGhost.i
	DefGhost.i

	IsCut.i
	DefCutMode.i
	DefCutRGB.l

	IsFalse.i
	DefFalseMode.i

	IsFilter.i
	DefFilterMode.i

	IsForm.i
	DefFormMode.i

	IsGrey.i
	DefGreyMode.i

	DefFlipMode.i

	IsInvert.i
	DefInvertMode.i

	DefPale.i
	DefShine.i

	DefZoomX.f
	DefZoomY.f

	PosX.i
	PosY.i

	RealWidth.i
	RealHeight.i

	Count.i
	Added.q
	Access.q
EndStructure
Structure	RS_Image
	State.i	; 0 - 100%
	x.i
	y.i
	IsOff.i
	IsAnimLoop.i	:	IsAnimFrame.i	:	DefAnimFrame.i	:	IsAnimStart.i	:	DefAnimStart.i	:	IsAnimNumb.i	:	DefAnimNumb.i	:	IsAnimDelay.i	:	DefAnimDelay.i
	DefFrameX.f		:	DefMenuID.i	: DefMenuSize.f	:	IsFrameBorder.i	:	IsFrameNumber.i
	IsAngle.i		:	DefAngle.i
	IsClear.i		:	DefClearRGB.l	:	DefClearRange.i
	IsColor.i		:	DefColor.i	:	DefColorRGB.l
	IsClipboard.i
	IsContrast.i	:	DefContrast.i	; %
	IsCut.i			:	DefCutMode.i	:	DefCutRGB.l
	IsFlip.i			:	DefFlipMode.i
	IsForm.i			:	DefFormMode.i
	IsBorder.i		:	DefBorder.i	:	DefBorderRGB.l
	IsZoom.i			:	DefZoom.i	:	DefZoomX.f	:	DefZoomY.f
	IsAlpha.i		:	DefAlpha.i
	IsPale.i			:	DefPale.i	:	DefPaleMode.i
	IsShadow.i		:	IsShadowX.i	:	IsShadowY.i	:	DefShadow.i	:	DefShadowX.i	:	DefShadowY.i	:	DefShadowLumen.i
	IsShift.i		:	DefShiftMask.i	; ShiftBitMask %1111111
	IsShine.i		:	DefShine.i	:	DefShineMode.i
	IsSwap.i			:	DefSwapMode.i
	IsGrey.i			:	DefGreyMode.i
	IsFalse.i		:	DefFalseMode.i
	IsEncode.i		:	IsFloyd.i	:	DefEncodeMode.i
	IsInvert.i		:	DefInvertMode.i
	IsGhost.i		:	DefGhost.i	:	IsGhostL.i	:	IsGhostR.i	:	IsGhostT.i	:	IsGhostB.i	:	IsGhostC.i	; Contour
	IsCrop.i			:	IsCropL.i	:	DefCropL.i	:	IsCropR.i	:	DefCropR.i	:	IsCropT.i	:	DefCropT.i	:	IsCropB.i	:	DefCropB.i
	IsFilter.i		:	DefFilterMode.i

	RealWidth.i
	RealHeight.i
	MinWidth.i
	MinHeight.i
	MaxWidth.i
	MaxHeight.i
	*FileMemory.Long
	FileLength.q
	cRGBA.l[16]
	IsTopList.i
	TopID.i
	List	Top.RS_Top()
EndStructure	:	Global	RS_Image.RS_Image
Structure	RS_Info
	IsInfo.i	; check
	File$
	Header$
	Frames.i
	Time.i
	Delay.i
	Width.i
	Height.i
	Colors.i
	Depth.i
	Size.q
EndStructure	:	Global	RS_Info.RS_Info
Structure	RS_Prefs
	IsAlias.i
	IsAlpha.i
	IsAuto.i
	IsBlink.i
	IsClear.i
	IsClose.i
	IsESC.i
	IsExist.i
	IsHide.i
	IsInfo.i
	IsLimit.i
	IsPos.i
	IsRaw.i
	IsRecent.i
	IsSave.i
	IsShadow.i
	IsTop.i
	Time.q
	PosX.i
	PosY.i
	Path$
	Ver$
EndStructure	:	Global	RS_Prefs.RS_Prefs
Structure	RS_PW
	IsPWFreeAuto.i	; clear password when autoclose
	IsPWSaveJPG.i	; save as protected jpeg (default png)
	IsPWTime.i		; erase passwort after 1h of last programmstart
	IsPWRestore.i	; save password
	PWTime.q
EndStructure	:	Global	RS_PW.RS_PW

Structure	RS_Clip
	ID.i
	Icon.i
	x.i
	y.i
EndStructure	:	Global	NewList	RS_Clip.RS_Clip()

Declare	Image_Init(File$, x=0, y=0)
Declare	Image_Flip(ID, Flags)
Declare	Image_Save(ID)
Declare	File_Load(File$, Flags=#Flag_DeCrypt|#Flag_Unpack)
Declare	File_Free()
Declare	Top_Update()
Declare	Top_Remove(ID)
Declare	Gadget_Update()
Declare	Clip_Add(i)

Global *hTopPtr	; TopList

IncludePath	"..\Global\Include\Modules\"	; adpat path
;IncludePath	"Include\Modules\"	; adpat path

XIncludeFile	"GDIP_Module.pbi"
XIncludeFile	"IFF_Module.pbi"
XIncludeFile	"XorCrypt_Module.pbi"
XIncludeFile	"Tools_Module.pbi"

DeclareModule	IsXUP
	IncludeFile	"XUnPack_Types.pbi"
	CompilerIf	#PB_Compiler_Processor	=	#PB_Processor_x64
		#XUP_FLAGS	=	#PB_All	!	(#XUP_JCG1|#XUP_PACK|#XUP_PX20)	; JCalG1 not supported in x64
	CompilerElse
		#XUP_FLAGS	=	#PB_All	!	(#XUP_PACK|#XUP_PX20)	; no packing, no decrypt ;#XUP_FLAGS	=	#PB_All	; default -> use all!
	CompilerEndIf
EndDeclareModule
XIncludeFile	"XUnPack_Module.pbi"

Procedure	Win_Callback(hWnd, uMsg, wParam, lParam)

	Static	ID_GAD

	Protected	n, t$

	Select uMsg

		Case	#WM_SETCURSOR

			n	=	GetProp_(wParam, "PB_ID")

			If	n	>	#Null	And	ID_GAD	<>	n

				ID_GAD	=	n

				Select	ID_GAD
					Case	#G_FILE	:	t$	=	"Recent filelist"
					Case	#G_SHOW	:	t$	=	"[F1] Show selected image (RMB = PopUp-Menu / Q = Abort)"
					Case	#G_REMOVE:	t$	=	"Remove selected image from recent filelist"
					Case	#G_OPEN	:	t$	=	"Open and show image with current parameters"
					Case	#G_CLIPBOARD	:	t$	=	"[F3] Show image from clipboard (cannot add to favorites)"
					Case	#G_PATH	:	t$	=	"Open path of selected image"
					Case	#G_PASTE	:	t$	=	"Select & show image from recent clipboard (cannot add to favorites)"
					Case	#G_IsOff	:	t$	=	"[F5] Switch all setups global On/Off"

					Case	#G_KeyList	:	t$	=	"Shortcuts"
					Case	#G_FmtList	:	t$	=	"Supported file formats"

					Case	#G_IsAlpha	:	t$	=	"Opacity On/Off"
					Case	#G_DefAlpha	:	t$	=	"Opacity factor 1% - 100%"

					Case	#G_IsAngle	:	t$	=	"Image rotation On/Off"
					Case	#G_DefAngle	:	t$	=	"Image rotation in +/- 360° degree"

					Case	#G_IsAnimDelay	:	t$	=	"Add ± delay to all frames by an animated GIF image On/Off"
					Case	#G_IsAnimFrame	:	t$	=	"Show the selected single frame of an animated GIF image On/Off"
					Case	#G_IsAnimNumb	:	t$	=	"Number of played frames On/Off"
					Case	#G_IsAnimStart	:	t$	=	"Start with framenumber On/Off"
					Case	#G_DefAnimDelay:	t$	=	"Delay ± time to add to all frames by an animated GIF image"
					Case	#G_DefAnimFrame:	t$	=	"Frame number of an animated GIF image"
					Case	#G_IsAnimLoop	:	t$	=	"Play as a seamless animation (Ping-Pong)"
					Case	#G_DefAnimNumb	:	t$	=	"Number of played frames"
					Case	#G_DefAnimStart:	t$	=	"Start animation with selected framenumber"
					Case	#G_FrameClear	:	t$	=	"Free preview of animframe"
					Case	#G_FrameCopy	:	t$	=	"Copy frame to clipboard"
					Case	#G_FrameID		:	t$	=	"Number of frame to preview"
					Case	#G_FrameImage	:	t$	=	"Preview of animframe"
					Case	#G_FrameSave	:	t$	=	"Save current frame as BMP/JPG/PNG"
					Case	#G_FrameShow	:	t$	=	"Show selected framenumber by aspect ratio"
					Case	#G_FramePreview:	t$	=	"Preview all frames as spritesheet"
					Case	#G_FrameSize	:	t$	=	"Size of preview by factor"
					Case	#G_FrameX		:	t$	=	"Horizontal frames in preview"
					Case	#G_FrameBorder	:	t$	=	"Draw border around animframes when preview as spritesheet"
					Case	#G_FrameNumber	:	t$	=	"Show number of frame in a spritesheet and animation"

					Case	#G_IsClear			:	t$	=	"Transparent color On/Off"
					Case	#G_DefClearRGB		:	t$	=	"Transparent color (RGB = $" + LSet(Hex(RS_Image\DefClearRGB), 6, "0") + ")"
					Case	#G_DefClearRange	:	t$	=	"Percent-Range of transparent color"

					Case	#G_IsColor		:	t$	=	"Colorize image On/Off"
					Case	#G_DefColor		:	t$	=	"Intensity to colorize 1% - 100%"
					Case	#G_DefColorRGB	:	t$	=	"Colorize image with color (RGB = $" + LSet(Hex(RS_Image\DefColorRGB), 6, "0") + ")"

					Case	#G_IsContrast	:	t$	=	"Contrast image On/Off"
					Case	#G_DefContrast	:	t$	=	"Contrast to 1% - 100%"

					Case	#G_IsCrop	:	t$	=	"Crop image On/Off"
					Case	#G_IsCropB	:	t$	=	"Crop from button On/Off"
					Case	#G_IsCropL	:	t$	=	"Crop from left On/Off"
					Case	#G_IsCropR	:	t$	=	"Crop from right On/Off"
					Case	#G_IsCropT	:	t$	=	"Crop from top On/Off"
					Case	#G_DefCropB	:	t$	=	"Crop 1% - 100% from bottom"
					Case	#G_DefCropL	:	t$	=	"Crop 1% - 100% from left"
					Case	#G_DefCropR	:	t$	=	"Crop 1% - 100% from right"
					Case	#G_DefCropT	:	t$	=	"Crop 1% - 100% from top"

					Case	#G_IsCut	:	t$	=	"Cut image by colormode On/Off"
					Case	#G_DefCutMode	:	t$	=	"Cutmode not equal or equal color"
					Case	#G_DefCutRGB	:	t$	=	"Color to cut image (RGB = $" + LSet(Hex(RS_Image\DefCutRGB), 6, "0") + ")"

					Case	#G_IsEncode	:	t$	=	"Encode image in bitdepth 1 - 8 On/Off"
					Case	#G_IsFloyd	:	t$	=	"Aply a Floyd-Steinberg dithering to encode an image On/Off"
					Case	#G_DefEncodeMode:	t$	=	"Bitdepth to encode an image (Brute = minimized palette)"

					Case	#G_IsShift				:	t$	=	"Reduce imagecolors by shifted bitmasking On/Off"
					Case	#G_IsSM0	To	#G_IsSM6	:	t$	=	"Maskbit " + Str(ID_GAD - #G_IsSM0)

					Case	#G_IsFalse		:	t$	=	"Changes the colors of an image into 256 false colors On/Off"
					Case	#G_DefFalseMode:	t$	=	"Color scheme for the false colors"

					Case	#G_IsFilter			:	t$	=	"Filter RGB from image On/Off"
					Case	#G_DefFilterMode	:	t$	=	"Mode of colorfilter"

					Case	#G_IsFlip		:	t$	=	"Flip image On/Off"
					Case	#G_DefFlipMode	:	t$	=	"Flip image in horizontal / vertical / mirror order"

					Case	#G_IsForm		:	t$	=	"Transform image On/Off"
					Case	#G_DefFormMode	:	t$	=	"Mode of transform"

					Case	#G_IsBorder		:	t$	=	"Aply a border around an image On/Off"
					Case	#G_DefBorder	:	t$	=	"Size of border"
					Case	#G_DefBorderRGB:	t$	=	"Color of border (RGB = $" + LSet(Hex(RS_Image\DefBorderRGB), 6, "0") + ")"

					Case	#G_IsGhost	:	t$	=	"Fade image border transparently On/Off"
					Case	#G_IsGhostB	:	t$	=	"Fade out to bottom"
					Case	#G_IsGhostC	:	t$	=	"Fade out according to image contour"
					Case	#G_IsGhostL	:	t$	=	"Fade out to the left"
					Case	#G_IsGhostR	:	t$	=	"Fade out to the right"
					Case	#G_IsGhostT	:	t$	=	"Fade out to top"
					Case	#G_DefGhost	:	t$	=	"Intensity of the edge fade-out 1% - 100%"

					Case	#G_IsShadow		:	t$	=	"Shadow On/Off"
					Case	#G_DefShadow	:	t$	=	"Intensity of shadow 1% - 100%"
					Case	#G_IsShadowX	:	t$	=	"Horizontal shadow On/Off"
					Case	#G_DefShadowX	:	t$	=	"Move horizontal shadowposition ±100"
					Case	#G_IsShadowY	:	t$	=	"Vertical shadow On/Off"
					Case	#G_DefShadowY	:	t$	=	"Move vertical shadowposition ±100"
					Case	#G_DefShadowLumen	:	t$	=	"Lightintensity to create shadow 1% - 100%"

					Case	#G_IsGrey		:	t$	=	"Changes the colors of an image to shades of grey On/Off"
					Case	#G_DefGreyMode	:	t$	=	"RGB grey tones"

					Case	#G_IsInvert			:	t$	=	"Invert colors On/Off"
					Case	#G_DefInvertMode	:	t$	=	"Inverted shades"

					Case	#G_IsPale		:	t$	=	"Pale image On/Off"
					Case	#G_DefPale		:	t$	=	"Intensity to pale the imagecolors 1% - 100%"
					Case	#G_DefPaleMode	:	t$	=	"Colormode of pale"

					Case	#G_IsShine		:	t$	=	"Shine imagecolors On/Off"
					Case	#G_DefShine		:	t$	=	"Intensity for the luminosity of the colors ±100%"
					Case	#G_DefShineMode:	t$	=	"Colormode of shine"

					Case	#G_IsSwap		:	t$	=	"Swap colors On/Off"
					Case	#G_DefSwapMode	:	t$	=	"RGB swap of colors"

					Case	#G_IsZoom	:	t$	=	"Resize image in percent On/Off"
					Case	#G_DefZoom	:	t$	=	"Custom size 1% - 1000%"

					Case	#G_PassClear	:	t$	=	"Clear password"
					Case	#G_PassDecrypt	:	t$	=	"Open a file and unprotect it with password (*.xor)"
					Case	#G_PassEncrypt	:	t$	=	"Open a file and protect it with password"
					Case	#G_PassClip		:	t$	=	"Protect clipboardimage with password and save it"
					Case	#G_IsPass		:	t$	=	"Show / hide password"
					Case	#G_Password		:	t$	=	"Global password to en-/decrypt images, not saved in prefs by default"

					Case	#G_PrefsDefault:	t$	=	"Reset settings to defaults"
					Case	#G_PrefsList	:	t$	=	"Global setups"
					Case	#G_PrefsLoad	:	t$	=	"Load and install a preferences"
					Case	#G_PrefsSave	:	t$	=	"Save preferences, password will not be saved"

					Case	#G_TopFile	:	t$	=	"Filepath of selected image"
					Case	#G_TopList	:	t$	=	"List of added favorites - Blue=URL, Green=GIF, Red=Password protected"
					Case	#G_TopRemove:	t$	=	"Remove selected image from favorites"
					Case	#G_TopRename:	t$	=	"Rename title of selected image"
					Case	#G_TopShow	:	t$	=	"[F2] Show selected image with defined setup (RMB = PopUp-Menu / Q = Abort)"
					Case	#G_TopTitle	:	t$	=	"Title of selected image"
					Case	#G_TopPath	:	t$	=	"Open path of selected image"
					Case	#G_TopCopy	:	t$	=	"Copy filepath to clipboard"

					Case	#G_ImageInfo:	t$	=	"Infos of last shown image"

					Default
						t$	=	RS_Prefs\Ver$
						;t$	=	Str(WindowMouseX(#W_MAIN))	+	" / "	+	Str(WindowMouseY(#W_MAIN))	:	ID_GAD	=	-1
				EndSelect

				I_INFO(t$)

			EndIf

	EndSelect

	ProcedureReturn	#PB_ProcessPureBasicEvents

EndProcedure
Procedure	Top_CallBack(hWnd, uMsg, wParam, lParam)

	Protected *Header.HD_NOTIFY
	Protected Result	=	CallWindowProc_(*hTopPtr, hWnd, uMsg, wParam, lParam)

	Static	iSortMode, iSortSize, iSortZoom, iSortPosition
	Protected	iOffset, iType, ID.q

	Select uMsg
		Case #WM_NOTIFY

			*Header	=	lParam

			If *Header\hdr\code	=	#HDN_ITEMCLICK	And	ListSize(RS_Image\Top())	>	#Null

				With	RS_Top
					Select	*Header\iItem
						Case	#TL_ID,
						    	#TL_ADDED	:	iOffset	=	OffsetOf(\Added)			:	iType	=	TypeOf(\Added)	; sort by date for entryID
						Case	#TL_ACCESS	:	iOffset	=	OffsetOf(\Access)			:	iType	=	TypeOf(\Access)
						Case	#TL_ALPHA	:	iOffset	=	OffsetOf(\DefAlpha)		:	iType	=	TypeOf(\DefAlpha)
						Case	#TL_ANGLE	:	iOffset	=	OffsetOf(\DefAngle)		:	iType	=	TypeOf(\DefAngle)
						Case	#TL_FRAME	:	iOffset	=	OffsetOf(\DefAnimFrame)	:	iType	=	TypeOf(\DefAnimFrame)
						Case	#TL_FORM		:	iOffset	=	OffsetOf(\DefFormMode)	:	iType	=	TypeOf(\DefFormMode)
						Case	#TL_CLEAR	:	iOffset	=	OffsetOf(\DefClearRGB)	:	iType	=	TypeOf(\DefClearRGB)
						Case	#TL_COLOR	:	iOffset	=	OffsetOf(\DefColorRGB)	:	iType	=	TypeOf(\DefColorRGB)
						Case	#TL_CONTRAST:	iOffset	=	OffsetOf(\DefContrast)	:	iType	=	TypeOf(\DefContrast)
						Case	#TL_COUNT	:	iOffset	=	OffsetOf(\Count)			:	iType	=	TypeOf(\Count)
						Case	#TL_CROP		:	iOffset	=	OffsetOf(\IsCrop)			:	iType	=	TypeOf(\IsCrop)
						Case	#TL_DELAY	:	iOffset	=	OffsetOf(\DefAnimDelay)	:	iType	=	TypeOf(\DefAnimDelay)
						Case	#TL_FLIP		:	iOffset	=	OffsetOf(\DefFlipMode)	:	iType	=	TypeOf(\DefFlipMode)
						Case	#TL_FORMAT	:	iOffset	=	OffsetOf(\Format$)		:	iType	=	TypeOf(\Format$)
						Case	#TL_INVERT	:	iOffset	=	OffsetOf(\DefInvertMode):	iType	=	TypeOf(\DefInvertMode)
						Case	#TL_PALE		:	iOffset	=	OffsetOf(\DefPale)		:	iType	=	TypeOf(\DefPale)

						Case	#TL_POSITION
							Select	iSortPosition
								Case	0,1	:	iOffset	=	OffsetOf(\PosX)	:	iType	=	TypeOf(\PosX)
								Case	2,3	:	iOffset	=	OffsetOf(\PosY)	:	iType	=	TypeOf(\PosY)
							EndSelect
							iSortPosition	+	1	:	If	iSortPosition	>	3	:	iSortPosition	=	0	:	EndIf

						Case	#TL_START	:	iOffset	=	OffsetOf(\DefAnimStart)	:	iType	=	TypeOf(\DefAnimStart)
						Case	#TL_NUMB		:	iOffset	=	OffsetOf(\DefAnimNumb)	:	iType	=	TypeOf(\DefAnimNumb)
						Case	#TL_SHINE	:	iOffset	=	OffsetOf(\DefShine)		:	iType	=	TypeOf(\DefShine)
						Case	#TL_SHADOW	:	iOffset	=	OffsetOf(\IsShadow)		:	iType	=	TypeOf(\IsShadow)
						Case	#TL_GHOST	:	iOffset	=	OffsetOf(\DefGhost)		:	iType	=	TypeOf(\DefGhost)
						Case	#TL_GREY		:	iOffset	=	OffsetOf(\DefGreyMode)	:	iType	=	TypeOf(\DefGreyMode)

						Case	#TL_ZOOM
							Select	iSortZoom
								Case	0,1	:	iOffset	=	OffsetOf(\DefZoomX)	:	iType	=	TypeOf(\DefZoomX)
								Case	2,3	:	iOffset	=	OffsetOf(\DefZoomY)	:	iType	=	TypeOf(\DefZoomY)
							EndSelect
							iSortZoom	+	1	:	If	iSortZoom	>	3	:	iSortZoom	=	0	:	EndIf

						Case	#TL_TITLE	:	iOffset	=	OffsetOf(\Title$)			:	iType	=	TypeOf(\Title$)

						Case	#TL_SIZE
							Select	iSortSize
								Case	0,1	:	iOffset	=	OffsetOf(\RealWidth)		:	iType	=	TypeOf(\RealWidth)
								Case	2,3	:	iOffset	=	OffsetOf(\RealHeight)	:	iType	=	TypeOf(\RealHeight)
							EndSelect
							iSortSize	+	1	:	If	iSortSize	>	3	:	iSortSize	=	0	:	EndIf

						Case	#TL_BORDER	:	iOffset	=	OffsetOf(\IsBorder)		:	iType	=	TypeOf(\IsBorder)
						Case	#TL_CUT		:	iOffset	=	OffsetOf(\DefCutRGB)		:	iType	=	TypeOf(\DefCutRGB)
						Default				:	iOffset	=	-1
					EndSelect
				EndWith

				If	iOffset	>=	#Null

					If	iSortMode	=	#PB_Sort_Ascending
						iSortMode	=	#PB_Sort_Descending
					Else
						iSortMode	=	#PB_Sort_Ascending
					EndIf

					ID	=	GetGadgetState(#G_TopList)
					If	ID	<	0	Or	ID	>	ListSize(RS_Image\Top())
						ID	=	0
					EndIf

					SelectElement(RS_Image\Top(), ID)
					ID	=	RS_Image\Top()\Added

					SortStructuredList(RS_Image\Top(), iSortMode, iOffset, iType)

					ForEach	RS_Image\Top()
						If	RS_Image\Top()\Added	=	ID
							RS_Image\TopID	=	ListIndex(RS_Image\Top())
							Break
						EndIf
					Next

					Top_Update()	; show sorted list-entries (select current)

				EndIf

			EndIf
	EndSelect

	ProcedureReturn Result

EndProcedure

Procedure.w	MouseWheelDelta()
	Protected i.w	=	(EventwParam() >> 16) & $FFFF
	ProcedureReturn -(i / 120)
EndProcedure

; Blit-Filter
Procedure	Blt_Alpha(x, y, Pen.l, Paper.l)

	Protected	a	=	M_IsALPHA(Paper)

	If	RS_Prefs\IsShadow	And	(a	=	0	Or	Paper	&	$00FFFFFF	=	0)
		ProcedureReturn	Paper
	ElseIf	a	=	0
		ProcedureReturn	#Null
	EndIf

	ProcedureReturn	(Pen	&	$00FFFFFF)	|	a

EndProcedure
Procedure	Blt_Clear(x, y, Pen.l, Paper.l)

	; set pen to transparent

	If	(Pen	&	$00FFFFFF)	=	(Paper	&	$00FFFFFF)	;Pen	=	Paper
		ProcedureReturn	#Null
	EndIf

	ProcedureReturn	Paper

EndProcedure
Procedure	Blt_Form(x, y, Pen.l, Paper.l)
	If	Paper	&	$00FFFFFF	=	$00FF00FF
		ProcedureReturn	Pen
	EndIf
	ProcedureReturn	#Null
EndProcedure
Procedure	Blt_Shaddow(x, y, Pen.l, Paper.l)
	ProcedureReturn	(Paper	&	$FF000000)
EndProcedure
Procedure	Blt_Ghost(x, y, Pen.l, Paper.l)

	If	M_IsALPHA(Paper)	=	#Null	:	ProcedureReturn	#Null	:	EndIf

	ProcedureReturn	(Paper	&	$00FFFFFF)	|	(Pen	&	$FF000000)

EndProcedure
Procedure	Blt_Pale(x, y, Pen.l, Paper.l)

	Protected	a	=	M_IsALPHA(Paper)

	If	a	=	#Null	:	ProcedureReturn	#Null	:	EndIf

	Protected	r	=	M_RED(Paper)
	Protected	g	=	M_GREEN(Paper)
	Protected	b	=	M_BLUE(Paper)

	Protected	c	=	Sqr(0.23 * r * r + 0.70 * g * g + 0.07 * b * b)

	Protected	Factor.f	=	Pen	*	0.1

 	r	*	Factor	:	r	+	c	:	If	r	>	255	:	r	=	255	:	EndIf
 	g	*	Factor	:	g	+	c	:	If	g	>	255	:	g	=	255	:	EndIf
 	b	*	Factor	:	b	+	c	:	If	b	>	255	:	b	=	255	:	EndIf

	;Paper	=	M_IsALPHA(Paper)	|	M_RGB(r|a, g|a, b|a)

	;Paper	=	AlphaBlend(a | M_RGB(r,g,b), a | M_RGB(c,c,c))

	Paper	=	a	|	M_RGB(r, g, b)

	ProcedureReturn	Paper

EndProcedure
Procedure	Blt_Grey(x, y, Pen.l, Paper.l)

	Protected	a	=	M_IsALPHA(Paper)

	If	a	=	0	:	ProcedureReturn	#Null	:	EndIf	; full transparent?

	Protected	r	=	M_RED(Paper)
	Protected	g	=	M_GREEN(Paper)
	Protected	b	=	M_BLUE(Paper)

	Protected	c	=	Sqr(0.23 * r * r + 0.70 * g * g + 0.07 * b * b)

	Select	Pen
		Case	1
			If	r	<	g	And	r	<	b
				r	=	c
			EndIf
			b	=	c
			g	=	c
		Case	2
			If	g	<	r	And	g	<	b
				g	=	c
			EndIf
			r	=	c
			b	=	c
		Case	3
			If	b	<	g	And	b	<	r
				b	=	c
			EndIf
			r	=	c
			g	=	c
		Default
			r	=	c
			g	=	c
			b	=	c
	EndSelect

	ProcedureReturn	a	|	M_RGB(r, g, b)

EndProcedure
Procedure	Blt_Shine(x, y, Pen.l, Paper.l)

	Protected	r	=	M_RED(Paper)
	Protected	g	=	M_GREEN(Paper)
	Protected	b	=	M_BLUE(Paper)

	Protected	c.f	=	(0.0255	*	Pen)

	Select	RS_Image\DefShineMode
		Case	1
			r	+	c	*	r	:	If	r	>	255	:	r	=	255	:	ElseIf	r	<	0	:	r	=	0	:	EndIf
		Case	2
			g	+	c	*	g	:	If	g	>	255	:	g	=	255	:	ElseIf	g	<	0	:	g	=	0	:	EndIf
		Case	3
			b	+	c	*	b	:	If	b	>	255	:	b	=	255	:	ElseIf	b	<	0	:	b	=	0	:	EndIf
		Default
			r	+	(c	*	r)	:	If	r	>	255	:	r	=	255	:	ElseIf	r	<	0	:	r	=	0	:	EndIf
			g	+	(c	*	g)	:	If	g	>	255	:	g	=	255	:	ElseIf	g	<	0	:	g	=	0	:	EndIf
			b	+	(c	*	b)	:	If	b	>	255	:	b	=	255	:	ElseIf	b	<	0	:	b	=	0	:	EndIf
	EndSelect

	Paper	=	M_IsALPHA(Paper)	|	M_RGB(r, g, b)

	ProcedureReturn	Paper

EndProcedure
Procedure	Blt_Color(x, y, Pen.l, Paper.l)

	Protected	a	=	M_IsALPHA(Paper)

	If	a	=	0
		ProcedureReturn	#Null
	ElseIf	RS_Prefs\IsShadow	And	Paper	<>	$FF000000	And	(a	=	0	Or	Paper	&	$00FFFFFF	=	0)
		ProcedureReturn	Paper
	EndIf

	ProcedureReturn	AlphaBlend(Pen, Paper)

EndProcedure
Procedure	Blt_Frame(x, y, Pen.l, Paper.l)

	Protected	a	=	M_IsALPHA(Paper)

	If	a	;&	$FF000000
		ProcedureReturn	a	|	(Pen	&	$00FFFFFF)
	EndIf

	ProcedureReturn	#Null

EndProcedure
Procedure	Blt_Invert(x, y, Pen.l, Paper.l)

	Protected	a	=	M_IsALPHA(Paper)

	Protected	r	=	M_RED(Paper)
	Protected	g	=	M_GREEN(Paper)
	Protected	b	=	M_BLUE(Paper)

	If	RS_Prefs\IsShadow	And	(a	=	0	Or	Paper	&	#White	=	0)
		ProcedureReturn	Paper
	ElseIf	a	=	0
		ProcedureReturn	#Null
	EndIf

	Select	Pen
		Case	1	:	r	=	$FF	!	r
		Case	2	:	g	=	$FF	!	g
		Case	3	:	b	=	$FF	!	b
		Default	; 0
			r	=	$FF	!	r
			g	=	$FF	!	g
			b	=	$FF	!	b
	EndSelect

	ProcedureReturn	(a	|	M_RGB(r,g,b))

EndProcedure
Procedure	Blt_Contrast(x, y, Pen.l, Paper.l)

	Protected	a	=	M_IsALPHA(Paper)

	If	a	=	0	:	ProcedureReturn	#Null	:	EndIf	; full transparent?

	Protected	r	=	M_RED(Paper)
	Protected	g	=	M_GREEN(Paper)
	Protected	b	=	M_BLUE(Paper)

	If	r	=	g	And	g	=	b	:	ProcedureReturn	Paper	:	EndIf	; black or gray?

	Protected	c.f	=	0.1	*	Pen

	r	* c + 127 * (1.0 - c)	:	If	r	>	255	:	r	=	255	:	ElseIf	r	<	0	:	r	=	0	:	EndIf
	g	* c + 127 * (1.0 - c)	:	If	g	>	255	:	g	=	255	:	ElseIf	g	<	0	:	g	=	0	:	EndIf
	b	* c + 127 * (1.0 - c)	:	If	b	>	255	:	b	=	255	:	ElseIf	b	<	0	:	b	=	0	:	EndIf

	Paper	=	a	|	M_RGB(r, g, b)

	ProcedureReturn	Paper

EndProcedure
Procedure	Blt_Swap(x, y, Pen.l, Paper.l)

	Protected	a	=	M_IsALPHA(Paper)

	If	a	=	#Null	:	ProcedureReturn	#Null	:	EndIf	; full transparent?

	Protected	r	=	M_RED(Paper)
	Protected	g	=	M_GREEN(Paper)
	Protected	b	=	M_BLUE(Paper)

	Select	Pen
		Case	1	:	Swap	r,g
		Case	2	:	Swap	b,g
		Default	:	Swap	r,b	; 0
	EndSelect

	Paper	=	a	|	M_RGB(r, g, b)

	ProcedureReturn	Paper

EndProcedure
Procedure	Blt_Filter(x, y, Pen.l, Paper.l)

; 	Protected	r	=	M_RED(Paper)
; 	Protected	g	=	M_GREEN(Paper)
; 	Protected	b	=	M_BLUE(Paper)

	Select	Pen;RS_Image\DefFilterMode
		Case	0	:	Paper	&	$FFFFFF00	; r	=	0
		Case	1	:	Paper	&	$FFFF00FF	; g	=	0
		Case	2	:	Paper	&	$FF00FFFF	; b	=	0
	EndSelect
; 	Select	Pen;RS_Image\DefFilterMode
; 		Case	0	:	r	=	(b + g) / 2
; 		Case	1	:	g	=	(r + b) / 2
; 		Case	2	:	b	=	(r + g) / 2
; 	EndSelect
; 	Select	Pen;RS_Image\DefFilterMode
; 		Case	0	:	r	>>	3	:	g	=	Tools::Min(255, g+r)	:	b	=	Tools::Min(255, b+r)	:	r	=	0
; 		Case	1	:	g	>>	3	:	r	=	Tools::Min(255, r+g)	:	b	=	Tools::Min(255, b+g)	:	g	=	0
; 		Case	2	:	b	>>	3	:	r	=	Tools::Min(255, r+b)	:	g	=	Tools::Min(255, g+b)	:	b	=	0
; 	EndSelect

	;Paper	=	M_IsALPHA(Paper)	|	M_RGB(r, g, b)

	ProcedureReturn	Paper

EndProcedure
Procedure	Blt_NoAlpha(x, y, Pen.l, Paper.l)

	Protected	a	=	M_IsALPHA(Paper)

	If	a	=	$FF000000	; Full Alpha?
		ProcedureReturn	Paper
	ElseIf	a	And	Paper	&	$00FFFFFF	<>	0	; Alpha? and Not black?
		ProcedureReturn	(Paper	|	$FF000000)	; Full alpha + color
	EndIf

	ProcedureReturn	#Null

EndProcedure

Procedure	Str_Crypt(*t.Character)

	Protected	i

	While	*t\c

		i	+	1
		If	i	>	255	:	i	=	1	:	EndIf

		If	i	<>	*t\c
			*t\c	!	i
		EndIf

		*t	+	SizeOf(Character)

	Wend

EndProcedure

Procedure	Menu_TimerOff(ID)
	SetMenuItemText(ID, #M_Time, "Time: Off"	+	#TAB$	+	"[T]")
EndProcedure
Procedure	Menu_TimerOn(ID)
	SetMenuItemText(ID, #M_Time, FormatDate("Time: %ii:%ss"	+	#TAB$	+	"[T]", (RS_Prefs\IsClose - ElapsedMilliseconds()) / 1000))
EndProcedure

Procedure	Init_Clear()

	With	RS_Image

		\State	=	0

		\IsAlpha	=	0
		\DefAlpha=	100

		\IsAngle	=	0
		\DefAngle=	0

		\IsAnimDelay	=	0
		\IsAnimFrame	=	0
		\IsAnimNumb		=	0
		\IsAnimStart	=	0
		\DefAnimDelay	=	0
		\IsAnimLoop		=	0

		\IsColor		=	0
		\DefColorRGB=	0
		\DefColor	=	0

		\IsFlip		=	0
		\DefFlipMode=	0

		\IsGhost		=	0
		\DefGhost	=	0
		\IsGhostC	=	0
		\IsGhostL	=	0
		\IsGhostR	=	0
		\IsGhostT	=	0
		\IsGhostB	=	0

		\IsPale		=	0
		\DefPale		=	0
		\DefPaleMode=	0

		\IsShine			=	0
		\DefShine		=	0
		\DefShineMode	=	0

		\IsZoom	=	0
		\DefZoomX=	0
		\DefZoomY=	0

		\IsBorder		=	0
		\DefBorder		=	0
		\DefBorderRGB	=	0

		\IsClear			=	0
		\DefClearRGB	=	0
		\DefClearRange	=	0

		\IsCrop	=	0
		\IsCropB	=	0
		\DefCropB=	0
		\IsCropL	=	0
		\DefCropL=	0
		\IsCropR	=	0
		\DefCropR=	0
		\IsCropT	=	0
		\DefCropT=	0

		\IsCut		=	0
		\DefCutMode	=	0
		\DefCutRGB	=	0

		\IsFalse			=	0
		\DefFalseMode	=	0

		\IsForm		=	0
		\DefFormMode=	0

		\IsFilter	=	0
		\DefFilterMode=0

		\IsGrey		=	0
		\DefGreyMode=	0

		\IsInvert		=	0
		\DefInvertMode	=	0

		\IsShadow		=	0
		\IsShadowX		=	0
		\IsShadowY		=	0
		\DefShadow		=	0
		\DefShadowLumen=	0

		\IsEncode		=	0
		\DefEncodeMode	=	0
		\IsFloyd			=	0

		\IsShift	=	0

		\IsContrast	=	0
		\DefContrast=	0

		\IsSwap		=	0
		\DefSwapMode=	0

	EndWith

EndProcedure

Procedure	Gadget_SetPanel()
	Select	GetGadgetState(#G_PANEL)
		Case	#Panel_Top		:	SetActiveGadget(#G_TopList)	:	SendMessage_(GadgetID(#G_TopList),	#LVM_ENSUREVISIBLE,	GetGadgetState(#G_TopList), 	0)
		Case	#Panel_Prefs	:	SetActiveGadget(#G_PrefsList)	:	SendMessage_(GadgetID(#G_PrefsList),#LVM_ENSUREVISIBLE,	GetGadgetState(#G_PrefsList),	0)
		Case	#Panel_Keys		:	SetActiveGadget(#G_KeyList)	:	SendMessage_(GadgetID(#G_KeyList),	#LVM_ENSUREVISIBLE,	GetGadgetState(#G_KeyList),	0)
		Case	#Panel_Formats	:	SetActiveGadget(#G_FmtList)	:	SendMessage_(GadgetID(#G_FmtList),	#LVM_ENSUREVISIBLE,	GetGadgetState(#G_FmtList),	0)
		Case	#Panel_Password:	SetActiveGadget(#G_Password)
	EndSelect
EndProcedure
Procedure	Gadget_SetColor(ID, Color.l, Front.l=0)

	Protected	w, h, t$

; 	Select	ID
; 		Case	#G_DefClear	:	t$	=	"Clear"
; 		Case	#G_DefColorRGB	:	t$	=	"Color"
; 	EndSelect

; 	If	Front	=	0
; 		Front	=	~Color & $00FFFFFF
; 	EndIf

	SetGadgetData(ID, Color)

	If	StartDrawing(CanvasOutput(ID))

		w	=	OutputWidth()
		h	=	OutputHeight()

		Box(0, 0 , w,	 h,	#Black)
		Box(1, 1 , w-2, h-2,	#White)
		Box(2, 2 , w-4, h-4,	$00FFFFFF & Color)

; 		If	t$
; 			DrawingFont(GetGadgetFont(#G_DefAlpha))
; 			DrawingMode(#PB_2DDrawing_Transparent)
; 			DrawText((w - TextWidth(t$))  * 0.5,
; 			         (h - TextHeight(t$)) * 0.5,
; 			         t$,
; 			         Front)
; 		EndIf

		StopDrawing()

	EndIf

EndProcedure
Procedure	Gadget_Disable(ID, State)

	Protected	Color.l

	If	GadgetType(ID)	=	#PB_GadgetType_Canvas
		If	State
			Color	=	GetGadgetData(ID)
			Gadget_SetColor(ID, $E9E9E9, $909090)
			SetGadgetData(ID, Color)
		Else
			Gadget_SetColor(ID, GetGadgetData(ID))
		EndIf
	EndIf

	DisableGadget(ID, State)

EndProcedure
Procedure	Gadget_DisableRegion(x0, y0, x1, y1, State)

	Protected	i

	If	State
		SetGadgetText(#G_IsOff, "Off")
	Else
		SetGadgetText(#G_IsOff, "On")
	EndIf

	For	i	=	#Gadget_Start	To	#Gadget_End
		If	IsGadget(i)	And
		  	GadgetX(i)	>=	x0	And
		  	GadgetY(i)	>=	y0	And
		  	GadgetX(i)	+	GadgetWidth(i)		<=	x1	And
		  	GadgetY(i)	+	GadgetHeight(i)	<=	y1	;And
		  	Gadget_Disable(i, State)	; Clear/Color
		EndIf
	Next

	If	State	=	0
		Gadget_Update()
	EndIf

EndProcedure
Procedure	Gadget_DisableRange(StartID, EndID, State)

	Protected	i

	If	State
		SetGadgetText(#G_IsOff, "Off")
	Else
		SetGadgetText(#G_IsOff, "On")
	EndIf

	While	StartID	<=	EndID
		If	IsGadget(StartID)
			Gadget_Disable(StartID, State)
		EndIf
		StartID	+	1
	Wend

	If	State
		I_TOOL(Chr($26AA))
		Gadget_Update()
	Else
		Gadget_Update()
	EndIf

EndProcedure
Procedure	Gadget_Ideal(ID, Type, x, y, t$, Flags=0)

	; Only Modern Theme Manifest

	Protected	SIZE.SIZE, *hG

	Select	Type
		Case	#PB_GadgetType_CheckBox
			*hG	=	CheckBoxGadget(ID, x, y, 1, 1, t$, Flags|#BS_MULTILINE)
			;SetGadgetFont(ID, FontID(#FNT_DEFAULT))
			;SetWindowLongPtr_(GadgetID(ID),#GWL_STYLE,GetWindowLongPtr_(GadgetID(ID),#GWL_STYLE) | #BS_MULTILINE)
		Case	#PB_GadgetType_Text
			*hG	=	TextGadget(ID, x, y, 1, 1, t$, Flags)
	EndSelect

	If	ID	=	#PB_Any
		ID		=	*hG
		*hG	=	GadgetID(ID)
	EndIf

	If	Type	<>	#PB_GadgetType_Text	;0	; modern theme only!

		SendMessage_(*hG, #BCM_GETIDEALSIZE, 0, @SIZE)

		If	SIZE\cx	<=	13	:	SIZE\cx	=	13	:	EndIf
		If	SIZE\cy	<=	13:	SIZE\cy	=	13	:	EndIf

	Else

		Protected	*hDC	=	CreateCompatibleDC_(0)
		Protected	*hOld	=	SelectObject_(*hDC, GetGadgetFont(ID))

		GetTextExtentPoint32_(*hDC, @t$, Len(t$), @SIZE)

		SelectObject_(*hDC, *hOld)
		DeleteDC_(*hDC)

		Select	Type
		Case	#PB_GadgetType_CheckBox
			SIZE\cx	+	SIZE\cy	+	4	; Checkbox
;  		Case	#PB_GadgetType_Text
;  			SIZE\cx	+	2
		EndSelect

	EndIf

	ResizeGadget(ID, #PB_Ignore, #PB_Ignore, SIZE\cx, SIZE\cy)

	ProcedureReturn	SIZE\cx

EndProcedure
Procedure	Gadget_AddFile(ID, t$, Count=32, Position=0)

	If	RS_Image\IsTopList	:	ProcedureReturn	:	EndIf

	Protected	i, i$, n

	Repeat

		n	+	1
		i$	=	StringField(t$, n, #LF$)

		If	i$	=	""	:	Break	:	EndIf

		i	=	0

		Repeat

			If	UCase(GetGadgetItemText(ID, i))	=	UCase(i$)
				RemoveGadgetItem(ID, i)
				i	=	-1
			EndIf

			i	+	1

		Until	i	>=	CountGadgetItems(ID)

		AddGadgetItem(ID, Position, i$)

		While	CountGadgetItems(ID)	>	Count
			RemoveGadgetItem(ID, CountGadgetItems(ID) - 1)
		Wend

	ForEver

	SetGadgetState(ID, 0)

EndProcedure
Procedure	Gadget_Update()	; ⚪⚫

	Protected	i, n, b, t$
	Static	p=-1

	b	=	GetGadgetState(#G_IsOff)

	; Tools
	DisableGadget(#G_DefAngle,	Bool(GetGadgetState(#G_IsAngle)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefFlipMode,	Bool(GetGadgetState(#G_IsFlip)=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefFormMode,	Bool(GetGadgetState(#G_IsForm)=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefZoom,	Bool(GetGadgetState(#G_IsZoom)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))

	DisableGadget(#G_DefBorder,Bool(GetGadgetState(#G_IsBorder)		=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	Gadget_Disable(#G_DefBorderRGB,Bool(GetGadgetState(#G_IsBorder)=	#PB_Checkbox_Unchecked	Or	b	<>	0))

	DisableGadget(#G_DefCutMode,	Bool(GetGadgetState(#G_IsCut)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	Gadget_Disable(#G_DefCutRGB,Bool(GetGadgetState(#G_IsCut)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))

	n	=	Bool(GetGadgetState(#G_IsGhost)	=	#PB_Checkbox_Unchecked	Or	b	<>	0)
	DisableGadget(#G_IsGhostC,	n)
	DisableGadget(#G_IsGhostL,	n)
	DisableGadget(#G_IsGhostR,	n)
	DisableGadget(#G_IsGhostT,	n)
	DisableGadget(#G_IsGhostB,	n)
	DisableGadget(#G_DefGhost, n)

	n	=	Bool(GetGadgetState(#G_IsCrop)	=	#PB_Checkbox_Unchecked	Or	b	<>	0)
	DisableGadget(#G_IsCropL, n)	:	DisableGadget(#G_DefCropL,	Bool(GetGadgetState(#G_IsCropL)	=	#PB_Checkbox_Unchecked	Or	n	<>	0))
	DisableGadget(#G_IsCropR, n)	:	DisableGadget(#G_DefCropR,	Bool(GetGadgetState(#G_IsCropR)	=	#PB_Checkbox_Unchecked	Or	n	<>	0))
	DisableGadget(#G_IsCropT, n)	:	DisableGadget(#G_DefCropT,	Bool(GetGadgetState(#G_IsCropT)	=	#PB_Checkbox_Unchecked	Or	n	<>	0))
	DisableGadget(#G_IsCropB, n)	:	DisableGadget(#G_DefCropB,	Bool(GetGadgetState(#G_IsCropB)	=	#PB_Checkbox_Unchecked	Or	n	<>	0))

	n	=	Bool(GetGadgetState(#G_IsShadow)	=	#PB_Checkbox_Unchecked	Or	b	<>	0)
	DisableGadget(#G_DefShadow,b)	:	DisableGadget(#G_DefShadow,	n)
	DisableGadget(#G_IsShadowX,n)	:	DisableGadget(#G_DefShadowX,	Bool(GetGadgetState(#G_IsShadowX)	=	#PB_Checkbox_Unchecked	Or	n<>0))
	DisableGadget(#G_IsShadowY,n)	:	DisableGadget(#G_DefShadowY,	Bool(GetGadgetState(#G_IsShadowY)	=	#PB_Checkbox_Unchecked	Or	n<>0))
	DisableGadget(#G_TxtLumen,	n)	:	DisableGadget(#G_DefShadowLumen,	n)

	; Color
	DisableGadget(#G_DefAlpha,			Bool(GetGadgetState(#G_IsAlpha)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefPale,			Bool(GetGadgetState(#G_IsPale)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))	:	DisableGadget(#G_DefPaleMode,	Bool(GetGadgetState(#G_IsPale)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefShine,			Bool(GetGadgetState(#G_IsShine)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))	:	DisableGadget(#G_DefShineMode,Bool(GetGadgetState(#G_IsShine)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefFalseMode,	Bool(GetGadgetState(#G_IsFalse)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefFilterMode,	Bool(GetGadgetState(#G_IsFilter)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefEncodeMode,	Bool(GetGadgetState(#G_IsEncode)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_IsFloyd,			Bool(GetGadgetState(#G_IsEncode)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))

	DisableGadget(#G_DefGreyMode,		Bool(GetGadgetState(#G_IsGrey)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefInvertMode,	Bool(GetGadgetState(#G_IsInvert)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefSwapMode,		Bool(GetGadgetState(#G_IsSwap)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefContrast,		Bool(GetGadgetState(#G_IsContrast)=#PB_Checkbox_Unchecked	Or	b	<>	0))

	Gadget_Disable(#G_DefClearRGB,Bool(GetGadgetState(#G_IsClear)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))	:	DisableGadget(#G_DefClearRange,	Bool(GetGadgetState(#G_IsClear)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	Gadget_Disable(#G_DefColor,	Bool(GetGadgetState(#G_IsColor)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))	:	Gadget_Disable(#G_DefColorRGB,	Bool(GetGadgetState(#G_IsColor)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))

	For	i	=	#G_IsSM6	To	#G_IsSM0	Step	-1
		n	=	Bool(RS_Image\DefShiftMask	&	(1	<<	(i	-	#G_IsSM0)))
		SetGadgetText(i,	Str(n))
		SetGadgetState(i,	Bool(n<>0 And	GetGadgetState(#G_IsShift)=#PB_Checkbox_Checked	And b=0))	; 0 or 1
	Next
	n	=	Bool(GetGadgetState(#G_IsShift)=#PB_Checkbox_Unchecked	Or	b=1)
	DisableGadget(#G_IsSM0,	n)
	DisableGadget(#G_IsSM1,	n)
	DisableGadget(#G_IsSM2,	n)
	DisableGadget(#G_IsSM3,	n)
	DisableGadget(#G_IsSM4,	n)
	DisableGadget(#G_IsSM5,	n)
	DisableGadget(#G_IsSM6,	n)

	; Anim
	DisableGadget(#G_DefAnimFrame,Bool(GetGadgetState(#G_IsAnimFrame)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefAnimDelay,Bool(GetGadgetState(#G_IsAnimDelay)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefAnimStart,Bool(GetGadgetState(#G_IsAnimStart)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))
	DisableGadget(#G_DefAnimNumb,	Bool(GetGadgetState(#G_IsAnimNumb)	=	#PB_Checkbox_Unchecked	Or	b	<>	0))

	; Protect
	If	GetGadgetState(#G_IsPWRestore)
		SetGadgetColor(#G_PWRestoreText, #PB_Gadget_FrontColor, #Red)
	Else
		SetGadgetColor(#G_PWRestoreText, #PB_Gadget_FrontColor, #PB_Default)
	EndIf

	n	=	0	; ⚪ All Off

	If	GetGadgetState(#G_IsOff)	=	0	; All On/Off ⚪⚫?
		If	GetGadgetState(#G_IsAlpha)		Or
		  	GetGadgetState(#G_IsClear)		Or
		  	GetGadgetState(#G_IsColor)		Or
		  	GetGadgetState(#G_IsContrast)	Or
		  	GetGadgetState(#G_IsEncode)	Or
		  	GetGadgetState(#G_IsFalse)		Or
		  	GetGadgetState(#G_IsFilter)	Or
		  	GetGadgetState(#G_IsGrey)		Or
		  	GetGadgetState(#G_IsInvert)	Or
		  	GetGadgetState(#G_IsPale)		Or
		  	GetGadgetState(#G_IsShift)		Or
		  	GetGadgetState(#G_IsShine)		Or
		  	GetGadgetState(#G_IsSwap)
			n	|	1	; ⚫ On
		EndIf
		If	GetGadgetState(#G_IsAngle)		Or
		  	GetGadgetState(#G_IsCrop)		Or
		  	GetGadgetState(#G_IsCut)		Or
		  	GetGadgetState(#G_IsFlip)		Or
		  	GetGadgetState(#G_IsForm)		Or
		  	GetGadgetState(#G_IsBorder)	Or
		  	GetGadgetState(#G_IsGhost)		Or
		  	GetGadgetState(#G_IsShadow)	Or
		  	GetGadgetState(#G_IsZoom)
			n	|	2	; ⚫ On
		EndIf
		If	GetGadgetState(#G_IsAnimDelay)	Or
		  	GetGadgetState(#G_IsAnimFrame)	Or
		  	GetGadgetState(#G_IsAnimNumb)		Or
		  	GetGadgetState(#G_IsAnimStart)	Or
		  	GetGadgetState(#G_IsAnimLoop)
			n	|	4	; ⚫ On
		EndIf
		If	n	<>	p
			p	=	n
			If	n	&	1	:	t$	=	"● "	:	Else	:	t$	=	"◌ "	:	EndIf	:	SetGadgetItemText(#G_PANEL, #Panel_Color,	t$ + #Panel_Color$)
			If	n	&	2	:	t$	=	"● "	:	Else	:	t$	=	"◌ "	:	EndIf	:	SetGadgetItemText(#G_PANEL, #Panel_Tools,	t$ + #Panel_Tools$)
			If	n	&	4	:	t$	=	"● "	:	Else	:	t$	=	"◌ "	:	EndIf	:	SetGadgetItemText(#G_PANEL, #Panel_Anim,	t$ + #Panel_Anim$)
		EndIf
	EndIf

	I_TOOL(Chr($26AA + Bool(n<>0)))	; Set ⚪Off / ⚫On

	; Panel specifc activation of gadgets
	Gadget_SetPanel()

EndProcedure
Procedure	Gadget_Color(StartID, EndID, Color.l)

	Color	&	$00FFFFFF

	While	StartID	<=	EndID
		If	IsGadget(StartID)
			Select	GadgetType(StartID)
				Case	#PB_GadgetType_Spin
					SetGadgetColor(StartID, #PB_Gadget_BackColor, Color)
			EndSelect
		EndIf
		StartID	+	1
	Wend

EndProcedure
Procedure	Gadget_ColorType(Type, Back.l, Front.l=#PB_Default)

	Protected	i

	If	Back	<>	#PB_Default	:	Back	&	$00FFFFFF	:	EndIf
	If	Front	<>	#PB_Default	:	Front	&	$00FFFFFF	:	EndIf

	For	i	=	0	To	#G_AboutInfo
		If	IsGadget(i)	And	GadgetType(i)	=	Type
			SetGadgetColor(i, #PB_Gadget_BackColor,	Back)
			SetGadgetColor(i, #PB_Gadget_FrontColor,	Front)
		EndIf
	Next

EndProcedure
Procedure	Gadget_Line(y)
	FrameGadget(#PB_Any, 0, y, GetGadgetAttribute(#G_PANEL, #PB_Panel_ItemWidth), 2, #Null$, #PB_Frame_Single)
EndProcedure
Procedure	Gadget_All(Mode)

	Protected	i

	If	Mode
		Mode	=	#PB_Checkbox_Checked
	Else
		Mode	=	#PB_Checkbox_Unchecked
	EndIf

	For	i	=	#Gadget_Start	To	#Gadget_End
		If	IsGadget(i)	And	GadgetType(i)	=	#PB_GadgetType_CheckBox
			SetGadgetState(i, Mode)
		EndIf
	Next

	SetGadgetState(#G_IsPass, Mode)
	SendMessage_(GadgetID(#G_Password), #EM_SETPASSWORDCHAR, 9679 * Bool(Mode=#PB_Checkbox_Unchecked), 0)	; "●"

	Gadget_Update()
	Gadget_SetPanel()

EndProcedure
Procedure	Gadget_ColorReq(ID, Color.l)

	Protected	lcc.CHOOSECOLOR

	With	lcc
		\lStructSize	=	SizeOf(CHOOSECOLOR)
		\hwndOwner		=	GetForegroundWindow_()
		\rgbResult		=	$00FFFFFF	&	Color
		\lpCustColors	=	@RS_Image\cRGBA	; must 16 Longs[]
		\Flags			=	#CC_FULLOPEN|#CC_RGBINIT
	EndWith

	If	ChooseColor_(@lcc)
		Color	=	lcc\rgbResult
		Gadget_SetColor(ID, Color)
	Else
		Color	=	-1
	EndIf

	ProcedureReturn	Color

EndProcedure
;-
;- *** File Load & Decrypt / IsCrypted / Free ***
Procedure	File_Free()

	With	RS_Image

		If	\FileMemory
			FreeMemory(\FileMemory)
		EndIf

		\FileLength	=	#Null
		\FileMemory	=	#Null

		XorCrypt::Free()

	EndWith

EndProcedure
Procedure	File_Load(File$, Flags=#Flag_DeCrypt|#Flag_Unpack)

	Protected	ID, *Memory, Password$

	XorCrypt::SetPassword(GetGadgetText(#G_Password))
	Password$	=	XorCrypt::GetPassword()

	With	RS_Image

		File_Free()

		If	StrStrI_(@File$, @"://")

			\FileMemory	=	ReceiveHTTPMemory(File$)

			If	\FileMemory	>	#Null
				ID	=	#True
				\FileLength	=	MemorySize(\FileMemory)
			EndIf

		Else

			ID	=	ReadFile(#PB_Any, File$)
			If	ID
				\FileLength	=	Lof(ID)
				\FileMemory	=	AllocateMemory(\FileLength)
				\FileLength	=	ReadData(ID, \FileMemory, \FileLength)
				CloseFile(ID)
			EndIf

		EndIf

		; DeCrypt & Unpack?
		While	ID

			ID	=	#False

			; *** DeCrypt? ************************************************************
			If	Flags	&	#Flag_DeCrypt

				If	Password$	And	XorCrypt::IsCryptedMemory(\FileMemory, 1)	=	XorCrypt::#XORCRYPT_ERR_OK
					ID	=	#True
					\FileLength	=	XorCrypt::LoadMemory(\FileMemory, \FileLength)
				EndIf

			EndIf

			; *** Unpack? ***************************************
			If	Flags	&	#Flag_Unpack	And	XUP::ID(\FileMemory)

				*Memory	=	XUP::Unpack(\FileMemory, \FileLength)

				If	XUP::Size()	And	*Memory	<>	\FileMemory

					ID	=	#True

					FreeMemory(\FileMemory)

					\FileLength	=	XUP::Size()
					\FileMemory	=	AllocateMemory(\FileLength)
					CopyMemory(*Memory, \FileMemory, \FileLength)

				EndIf

				XUP::Free()

			EndIf

		Wend

	EndWith

	ProcedureReturn	Bool(RS_Image\FileMemory>0)

EndProcedure
Procedure	File_Encrypt()

	; Encrypt image with password

	Protected	File$, Save$, IsOK, iSize.q
	Static	Pattern

	XorCrypt::SetPassword(GetGadgetText(#G_Password))

	If	XorCrypt::GetPassword()	=	""
		Tools::InfoRequest("Encrypt", "Please enter a password.")
		ProcedureReturn
	EndIf

	File$	=	OpenFileRequester("Encrypt file", GetGadgetText(#G_FILE), "All images|" + PeekS(?l_IM) + PeekS(?l_ID) + "|All files|*.*", Pattern);, WindowID(0))

	If	File$	=	""	:	ProcedureReturn	:	EndIf

	Pattern	=	SelectedFilePattern()

	If	XorCrypt::IsCrypted(File$) = XorCrypt::#XORCRYPT_ERR_NOTCRYPTED	And	XorCrypt::Load(File$) = XorCrypt::#XORCRYPT_ERR_OK	; no decrypt
		If	UCase(Right(File$, 4))	<>	".XOR"
			File$	 + ".xor"
		EndIf
		Save$	=	SaveFileRequester("Save Encrypted", File$, "Encrypted|*.xor|All files|*.*", 0)
		If	Save$
			If	FileSize(Save$)	>	0	And	Tools::InfoRequest("Encrypt", Save$ + "||already exist, overwrite?", "Yes;No") <> 0
				Save$	=	#Null$
			EndIf
			If	Save$
				iSize	=	XorCrypt::Save(Save$, 1)
			EndIf
		EndIf
	EndIf

	XorCrypt::Free()

	If	Save$
 		If	iSize	>	0
 			If	Tools::InfoRequest("Encrypted", "File has been successfully encrypted.||" + Save$, "OK;Path")	=	1
 				Tools::Browse(Save$)
 			EndIf
		Else
			Tools::InfoRequest("Error", "The file could not be encrypted.||" + Save$)
		EndIf
	EndIf

EndProcedure
Procedure	File_Decrypt()

	; Decrypt image with password

	Protected	File$, Save$, iSize.q
	Static	Pattern

	XorCrypt::SetPassword(GetGadgetText(#G_Password))

	If	XorCrypt::GetPassword()	=	""
		Tools::InfoRequest("Decrypt", "Please enter a password.")
		ProcedureReturn
	EndIf

	File$	=	OpenFileRequester("Encrypt file", GetGadgetText(#G_FILE), "All images|" + PeekS(?l_IM) + PeekS(?l_ID) + "|All files|*.*", Pattern);, WindowID(0))
	If	File$	=	""	:	ProcedureReturn	:	EndIf

	Pattern	=	SelectedFilePattern()

	If	XorCrypt::IsCrypted(File$)	=	XorCrypt::#XORCRYPT_ERR_OK	And	XorCrypt::Load(File$)	=	XorCrypt::#XORCRYPT_ERR_OK
		If	UCase(Right(File$, 4))	=	".XOR"
			File$	=	GetPathPart(File$)	+	GetFilePart(File$, #PB_FileSystem_NoExtension)
		EndIf
		Save$	=	SaveFileRequester("Save Decrypted", File$, "All files|*.*", 0)
		If	FileSize(Save$)	>	0	And	Tools::InfoRequest("Decrypt", Save$ + "||already exist, overwrite?", "Yes;No") <> 0
			Save$	=	#Null$
		EndIf
		If	Save$
			iSize	=	XorCrypt::Save(Save$, 0)
		EndIf
	EndIf

	XorCrypt::Free()

	If	Save$
		If	iSize
			If	Tools::InfoRequest("Decrypted", "File has been successfully decrypted.||" + Save$, "OK;Path")	=	1
				Tools::Browse(Save$)
			EndIf
		Else
			Tools::InfoRequest("Error", "The file could not be decrypted.||" + Save$)
		EndIf
	EndIf

EndProcedure
;-
;- *** TOP-FAVORITES ***
Procedure	IsTop(File$)

	If	ListSize(RS_Image\Top())	=	#Null	:	ProcedureReturn	#False	:	EndIf

	Protected	RetVal

	With	RS_Image
		If	\IsClipboard	=	0

			File$	=	UCase(File$)

			PushListPosition(\Top())

			ForEach	\Top()
				If	UCase(\Top()\File$)	=	File$				And
				  	\Top()\DefAlpha		=	\DefAlpha		And
				  	\Top()\DefAngle		=	\DefAngle		And
				  	\Top()\DefBorder		=	\DefBorder		And
				  	\Top()\DefBorderRGB	=	\DefBorderRGB	And
				  	\Top()\DefClearRGB	=	\DefClearRGB	And
				  	\Top()\DefClearRange	=	\DefClearRange	And
				  	\Top()\DefColorRGB	=	\DefColorRGB	And
				  	\Top()\DefContrast	=	\DefContrast	And
				  	\Top()\DefCropB		=	\DefCropB		And
					\Top()\DefCropL		=	\DefCropL		And
					\Top()\DefCropR		=	\DefCropR		And
					\Top()\DefCropT		=	\DefCropT		And
				  	\Top()\DefFalseMode	=	\DefFalseMode	And
				  	\Top()\DefFlipMode	=	\DefFlipMode	And
				  	\Top()\DefFormMode	=	\DefFormMode	And
				  	\Top()\DefGhost		=	\DefGhost		And
				  	\Top()\DefGreyMode	=	\DefGreyMode	And
				  	\Top()\DefInvertMode	=	\DefInvertMode	And
				  	\Top()\DefPale			=	\DefPale			And
				  	\Top()\DefShadowX		=	\DefShadowX		And
				  	\Top()\DefShadowY		=	\DefShadowY		And
				  	\Top()\DefShadowLumen=\DefShadowLumen	And
				  	\Top()\DefShine		=	\DefShine		And
				  	\Top()\DefZoomX		=	\DefZoomX		And
				  	\Top()\DefZoomY		=	\DefZoomY		And
				  	\Top()\IsBorder		=	\IsBorder		And
				  	\Top()\IsClear			=	\IsClear			And
				  	\Top()\IsCrop			=	\IsCrop			And
				  	\Top()\IsFalse			=	\IsFalse			And
				  	\Top()\IsForm			=	\IsForm			And
				  	\Top()\IsGrey			=	\IsGrey			And
				  	\Top()\IsInvert		=	\IsInvert		And
				  	\Top()\IsShadow		=	\IsShadow		And
				  	\Top()\PosX				=	WindowX(#W_IMAGE)	And
				  	\Top()\PosY				=	WindowY(#W_IMAGE)
					RetVal	=	#True
					Break
				EndIf
			Next

			PopListPosition(\Top())

		EndIf
	EndWith

	ProcedureReturn	RetVal

EndProcedure
Procedure	Top_Add(File$)

	If	IsTop(File$)	:	ProcedureReturn	#False	:	EndIf

	Protected	i

	With	RS_Image

		FirstElement(\Top())
		InsertElement(\Top())

		\Top()\File$		=	File$
		\Top()\Format$		=	UCase(GetExtensionPart(File$))
		\Top()\Title$		=	GetFilePart(File$, #PB_FileSystem_NoExtension)

		\Top()\RealWidth	=	\RealWidth
		\Top()\RealHeight	=	\RealHeight

		\Top()\DefAlpha=	\DefAlpha

		\Top()\DefPale		=	\DefPale
		\Top()\DefShine	=	\DefShine
		\Top()\DefContrast=	\DefContrast
		\Top()\DefAngle	=	\DefAngle
		\Top()\DefFlipMode=	\DefFlipMode
		\Top()\IsClear		=	\IsClear	:	\Top()\DefClearRGB	=	\DefClearRGB	:	\Top()\DefClearRange	=	\DefClearRange
		\Top()\DefColorRGB=	\DefColorRGB

		\Top()\IsFalse		=	\IsFalse	:	\Top()\DefFalseMode	=	\DefFalseMode
		\Top()\IsFilter	=	\IsFilter:	\Top()\DefFilterMode	=	\DefFilterMode
		\Top()\IsGrey		=	\IsGrey	:	\Top()\DefGreyMode	=	\DefGreyMode
		\Top()\IsInvert	=	\IsInvert:	\Top()\DefInvertMode	=	\DefInvertMode

		i	=	#Null
		If	\IsGhost	;GetGadgetState(#G_IsGhost)
			i	|	#Flag_Ghost
			If	\IsGhostB	:	i	|	#Flag_GhostB	:	EndIf
			If	\IsGhostC	:	i	|	#Flag_GhostC	:	EndIf
			If	\IsGhostL	:	i	|	#Flag_GhostL	:	EndIf
			If	\IsGhostR	:	i	|	#Flag_GhostR	:	EndIf
			If	\IsGhostT	:	i	|	#Flag_GhostT	:	EndIf
			\Top()\IsGhost	=	i
			\Top()\DefGhost=	\DefGhost
		EndIf

		If	\IsShadow
			\Top()\IsShadow	=	\IsShadow
			\Top()\DefShadow	=	\DefShadow
			\Top()\DefShadowX	=	\DefShadowX
			\Top()\DefShadowY	=	\DefShadowY
			\Top()\DefShadowLumen	=	\DefShadowLumen
		EndIf

		\Top()\DefZoomX	=	\DefZoomX	;(1.0	/	\RealWidth)		*	WindowWidth(#W_IMAGE)
		\Top()\DefZoomY	=	\DefZoomY	;(1.0	/	\RealHeight)	*	WindowHeight(#W_IMAGE)

		If	\IsCrop
			\Top()\IsCrop		=	\IsCrop
			\Top()\DefCropB	=	\DefCropB
			\Top()\DefCropL	=	\DefCropL
			\Top()\DefCropR	=	\DefCropR
			\Top()\DefCropT	=	\DefCropT
		EndIf

		If	\IsCut
			\Top()\IsCut		=	\IsCut
			\Top()\DefCutMode	=	\DefCutMode
			\Top()\DefCutRGB	=	\DefCutRGB
		EndIf

		If	\IsForm
			\Top()\IsForm		=	\IsForm
			\Top()\DefFormMode=	\DefFormMode
		EndIf

		If	\IsBorder
			\Top()\IsBorder		=	\IsBorder
			\Top()\DefBorder		=	\DefBorder
			\Top()\DefBorderRGB	=	\DefBorderRGB
		EndIf

		If	ImageFrameCount(#I_MAIN)	>	1
			If	\IsAnimFrame	:	\Top()\DefAnimFrame	=	\DefAnimFrame	:	EndIf
			If	\IsAnimDelay	:	\Top()\DefAnimDelay	=	\DefAnimDelay	:	EndIf
			If	\IsAnimStart	:	\Top()\DefAnimStart	=	\DefAnimStart	:	EndIf
			If	\IsAnimNumb		:	\Top()\DefAnimNumb	=	\DefAnimNumb	:	EndIf
			\Top()\IsAnimLoop	=	\IsAnimLoop
		EndIf

		\Top()\PosX	=	WindowX(#W_IMAGE)
		\Top()\PosY	=	WindowY(#W_IMAGE)

		\Top()\Added	=	Date()	; added date
		;\Top()\Access		=	0

	EndWith

	ProcedureReturn	#True

EndProcedure
Procedure	Top_Update()

	If	IsGadget(#G_TopList)	=	0	:	ProcedureReturn	:	EndIf

	Protected	t$, i, Align.LV_COLUMN

	ClearGadgetItems(#G_TopList)

	ForEach	RS_Image\Top()
		With	RS_Image\Top()

			If	\DefZoomX	<=	#Null	:	\DefZoomX	=	1.0	:	EndIf
			If	\DefZoomY	<=	#Null	:	\DefZoomY	=	1.0	:	EndIf
			If	\DefAlpha	<=	#Null	:	\DefAlpha	=	100	:	EndIf

			AddGadgetItem(#G_TopList, -1, Str(i + 1))	; *** ID ***

			If	i	&	1	=	0
				SetGadgetItemColor(#G_TopList, i, #PB_Gadget_BackColor, #RGB_LIST)
			EndIf

			SetGadgetItemText(#G_TopList, i, \Title$,		#TL_TITLE)
			SetGadgetItemText(#G_TopList, i, \Format$,	#TL_FORMAT)

			If	\Format$	=	"XOR"	; Password?
				SetGadgetItemColor(#G_TopList, i, #PB_Gadget_FrontColor, #RGB_ALERT)
			ElseIf	\Format$	=	"GIF"	And	\DefAnimFrame	=	0
				SetGadgetItemColor(#G_TopList, i, #PB_Gadget_FrontColor, #RGB_ANIM)
			ElseIf	StrStrI_(@\File$, @"://")	; HTTP?
				SetGadgetItemColor(#G_TopList, i, #PB_Gadget_FrontColor, #RGB_LINK)
			EndIf

			SetGadgetItemText(#G_TopList,	i,	Str(\RealWidth) + " × " + Str(\RealHeight),	#TL_SIZE)

			If	\DefZoomX	<>	1.0	Or	\DefZoomY	<>	1.0
				t$	=	StrF(\DefZoomX, 2) + " × " + StrF(\DefZoomY, 2)
			Else
				t$	=	"-"
			EndIf
			SetGadgetItemText(#G_TopList, i, t$, #TL_ZOOM)

			If	\DefAngle	:	t$	=	Str(\DefAngle) + "°"	:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$,	#TL_ANGLE)

			t$	=	#Null$
			If	\DefFlipMode
				If	\DefFlipMode	&	#Flag_FlipX	:	t$	+	"X"	:	EndIf
				If	\DefFlipMode	&	#Flag_FlipY	:	t$	+	"Y"	:	EndIf
			Else
				t$	=	"-"
			EndIf
			SetGadgetItemText(#G_TopList, i, t$, #TL_FLIP)

			If	\DefAnimFrame	:	t$	=	Str(\DefAnimFrame)	:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_FRAME)
			If	\DefAnimDelay	:	t$	=	Str(\DefAnimDelay)	:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_DELAY)
			If	\DefAnimStart	:	t$	=	Str(\DefAnimStart)	:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_START)
			If	\DefAnimNumb	:	t$	=	Str(\DefAnimNumb)		:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_NUMB)
			If	\IsAnimLoop		:	t$	=	"✓"						:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_LOOP)

			If	\IsClear
				;t$	=	RSet(Hex(\DefClearRGB, #PB_Long), 6, "0")
				t$	=	Str(\DefClearRange)
				SetGadgetItemColor(#G_TopList, i, #PB_Gadget_BackColor,	 \DefClearRGB&$00FFFFFF,	#TL_CLEAR)
				SetGadgetItemColor(#G_TopList, i, #PB_Gadget_FrontColor,	~\DefClearRGB&$00FFFFFF,	#TL_CLEAR)
			Else
				t$	=	"-"
			EndIf
			SetGadgetItemText(#G_TopList, i, t$, #TL_CLEAR)

			If	\DefColorRGB
				t$	=	RSet(Hex(\DefColorRGB, #PB_Long), 6, "0")
				SetGadgetItemColor(#G_TopList, i, #PB_Gadget_BackColor,	 \DefColorRGB & $00FFFFFF,	#TL_COLOR)
				SetGadgetItemColor(#G_TopList, i, #PB_Gadget_FrontColor, ~\DefColorRGB & $00FFFFFF,	#TL_COLOR)
			Else
				t$	=	"-"
			EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_COLOR)

			If	\DefAlpha	<>	100
				t$	=	Str(\DefAlpha)
			Else
				t$	=	"-"
			EndIf
			SetGadgetItemText(#G_TopList, i, t$, #TL_ALPHA)

			If	\DefPale		:	t$	=	Str(\DefPale)		:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_PALE)
			If	\DefShine	:	t$	=	Str(\DefShine)		:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_SHINE)
			If	\DefContrast:	t$	=	Str(\DefContrast)	:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_CONTRAST)

			If	\IsGhost	&	#Flag_Ghost
				t$	=	""
				If	\IsGhost	&	#Flag_GhostC	:	t$	+	"C"	:	EndIf
				If	\IsGhost	&	#Flag_GhostL	:	t$	+	"L"	:	EndIf
				If	\IsGhost	&	#Flag_GhostR	:	t$	+	"R"	:	EndIf
				If	\IsGhost	&	#Flag_GhostT	:	t$	+	"T"	:	EndIf
				If	\IsGhost	&	#Flag_GhostB	:	t$	+	"B"	:	EndIf
				SetGadgetItemText(#G_TopList, i, t$ + "=" + Str(\DefGhost), #TL_GHOST)
			Else
				SetGadgetItemText(#G_TopList, i, "-",	#TL_GHOST)
			EndIf

			If	\IsShadow
				t$	=	Str(\DefShadow)	+
				  	 	",X"	+	Str(\DefShadowX)	+
				  	 	",Y"	+	Str(\DefShadowY)	+
				  	 	",L"	+	Str(\DefShadowLumen)
			Else
				t$	=	"-"
			EndIf
			SetGadgetItemText(#G_TopList, i, t$,	#TL_SHADOW)

			t$	=	#Null$
			If	\IsCrop
				If	\DefCropL	:	t$	+	"L"	+	Str(\DefCropL)	+	","	:	EndIf
				If	\DefCropR	:	t$	+	"R"	+	Str(\DefCropR)	+	","	:	EndIf
				If	\DefCropT	:	t$	+	"T"	+	Str(\DefCropT)	+	","	:	EndIf
				If	\DefCropB	:	t$	+	"B"	+	Str(\DefCropB)	+	","	:	EndIf
			EndIf
			If	t$
				t$	=	Trim(t$, ",")
			Else
				t$	=	"-"
			EndIf
			SetGadgetItemText(#G_TopList, i, t$, #TL_CROP)

			If	\IsCut
				If	\DefCutMode
					t$	=	"="
				Else
					t$	=	"≠"
				EndIf
				;t$	+	RSet(Hex(\DefCutRGB, #PB_Long), 6, "0")
				SetGadgetItemColor(#G_TopList, i, #PB_Gadget_BackColor,	 \DefCutRGB & $00FFFFFF,	#TL_CUT)
				SetGadgetItemColor(#G_TopList, i, #PB_Gadget_FrontColor, ~\DefCutRGB & $00FFFFFF,	#TL_CUT)
			Else
				t$	=	"-"
			EndIf
			SetGadgetItemText(#G_TopList, i, t$, #TL_CUT)

			If	\IsForm	:	t$	=	GetGadgetItemText(#G_DefFormMode, 	\DefFormMode)	:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_FORM)
			If	\IsFalse	:	t$	=	GetGadgetItemText(#G_DefFalseMode,	\DefFalseMode)	:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_FALSE)
			If	\IsFilter:	t$	=	GetGadgetItemText(#G_DefFilterMode,	\DefFilterMode):	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_FILTER)
			If	\IsGrey	:	t$	=	GetGadgetItemText(#G_DefGreyMode,	\DefGreyMode)	:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_GREY)		;"✓"
			If	\IsInvert:	t$	=	GetGadgetItemText(#G_DefInvertMode,	\DefInvertMode):	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_INVERT)	;"✓"

			If	\IsBorder
				t$	=	Str(\DefBorder)
				SetGadgetItemColor(#G_TopList,i, #PB_Gadget_BackColor,   \DefBorderRGB & $00FFFFFF, #TL_BORDER)
				SetGadgetItemColor(#G_TopList,i, #PB_Gadget_FrontColor, ~\DefBorderRGB & $00FFFFFF, #TL_BORDER)
			Else
				t$	=	"-"
			EndIf
			SetGadgetItemText(#G_TopList, i, t$, #TL_BORDER)

			SetGadgetItemText(#G_TopList, i, Str(\PosX) + " , " + Str(\PosY),	#TL_POSITION)

			SetGadgetItemText(#G_TopList, i, FormatDate(#DATE_MASK$, \Added), #TL_ADDED)

			If	\Access	:	t$	=	FormatDate(#DATE_MASK$, \Access)	:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_ACCESS)
			If	\Count	:	t$	=	Str(\Count)								:	Else	:	t$	=	"-"	:	EndIf	:	SetGadgetItemText(#G_TopList, i, t$, #TL_COUNT)

			i	+	1

		EndWith
	Next

	Align\mask	=	#LVCF_FMT
	Align\fmt	=	#LVCFMT_CENTER
	For	i	=	0	To	#TL_COUNT
		;SetGadgetItemAttribute(#G_TopList, -1, #PB_ListIcon_ColumnAlignment, #PB_ListIcon_Center, i)
		SendMessage_(GadgetID(#G_TopList), #LVM_SETCOLUMN, i, @Align)
		SendMessage_(GadgetID(#G_TopList), #LVM_SETCOLUMNWIDTH, i, #LVSCW_AUTOSIZE_USEHEADER)
	Next

	Align\fmt	=	#LVCFMT_LEFT
	SendMessage_(GadgetID(#G_TopList), #LVM_SETCOLUMN, #TL_TITLE, @Align)
	;SetGadgetItemAttribute(#G_TopList, -1, #PB_ListIcon_ColumnAlignment, #PB_ListIcon_Left, #TL_TITLE)
	;SendMessage_(GadgetID(#G_TopList), #LVM_SETCOLUMNWIDTH, 1, #LVSCW_AUTOSIZE_USEHEADER)
	;SetGadgetItemAttribute(#G_TopList, -1, #PB_ListIcon_ColumnAlignment, #PB_ListIcon_Right, 4)	; Angle

	With	RS_Image
		If	ListSize(\Top())
			If	\TopID	>	ListSize(\Top())
				\TopID	=	ListSize(\Top())	-	1
			EndIf
			SetGadgetState(#G_TopList, \TopID)
			SelectElement(\Top(), \TopID)
			SetGadgetText(#G_TopTitle,	\Top()\Title$)
			SetGadgetText(#G_TopFile,	\Top()\File$)
			SendMessage_(GadgetID(#G_TopFile), #EM_SETSEL, #MAX_PATH, -1)
			i	=	GetGadgetItemColor(#G_TopList, \TopID, #PB_Gadget_FrontColor)
			SetGadgetColor(#G_TopTitle,#PB_Gadget_FrontColor, i)
			If	StrStrI_(@\Top()\File$, @"://")
				SetGadgetColor(#G_TopFile,	#PB_Gadget_FrontColor, #RGB_LINK)
			Else
				SetGadgetColor(#G_TopFile,	#PB_Gadget_FrontColor, i)
			EndIf
		EndIf
	EndWith

EndProcedure
Procedure	Top_Show(ID)

	; Show top favorite with pre-settings

	If	ID	<	#Null	Or	ID	>=	ListSize(RS_Image\Top())	:	ProcedureReturn	:	EndIf

	With	RS_Image

		RS_Info\IsInfo	=	#False	; important!

		Repeat

			Init_Clear()

			\IsTopList	=	#True	; do not add to the recentlist

			RS_Prefs\IsBlink	=	Bool(GetGadgetItemState(#G_PrefsList, #PL_BLINK) & #PB_ListIcon_Checked)	*	8	; Blink?

			\TopID	=	ID

			SelectElement(\Top(), \TopID)

			\IsClipboard	=	0	; get image from clipboard?

			\Top()\Access	=	Date()	; last access
			\Top()\Count	+	1			; number of shown
			SetGadgetItemText(#G_TopList, \TopID, Str(\Top()\Count), #TL_COUNT)
			SetGadgetItemText(#G_TopList, \TopID, FormatDate(#DATE_MASK$, \Top()\Access), #TL_ACCESS)

			RS_Image\x	=	\Top()\PosX	; Position on desktop
			RS_Image\y	=	\Top()\PosY

			\IsClear			=	\Top()\IsClear		; Point(0,0) Transparency
			\DefClearRGB	=	\Top()\DefClearRGB
			\DefClearRange	=	\Top()\DefClearRange

			\IsGhost		=	\Top()\IsGhost		; ghost
			\IsGhostC	=	\IsGhost	&	#Flag_GhostC
			\IsGhostL	=	\IsGhost	&	#Flag_GhostL
			\IsGhostR	=	\IsGhost	&	#Flag_GhostR
			\IsGhostT	=	\IsGhost	&	#Flag_GhostT
			\IsGhostB	=	\IsGhost	&	#Flag_GhostB
			\IsGhost		&	#Flag_Ghost
			\DefGhost	=	\Top()\DefGhost

			\IsShadow	=	\Top()\IsShadow
			\DefShadow	=	\Top()\DefShadow
			\DefShadowX	=	\Top()\DefShadowX
			\DefShadowY	=	\Top()\DefShadowY
			\DefShadowLumen	=	\Top()\DefShadowLumen

			\IsCrop		=	\Top()\IsCrop
			\DefCropB	=	\Top()\DefCropB
			\DefCropL	=	\Top()\DefCropL
			\DefCropR	=	\Top()\DefCropR
			\DefCropT	=	\Top()\DefCropT

			\IsCut		=	\Top()\IsCut
			\DefCutMode	=	\Top()\DefCutMode
			\DefCutRGB	=	\Top()\DefCutRGB

			\IsForm		=	\Top()\IsForm	:	\DefFormMode	=	\Top()\DefFormMode

			\IsBorder	=	\Top()\IsBorder	:	\DefBorder	=	\Top()\DefBorder	:	\DefBorderRGB=	\Top()\DefBorderRGB

			\IsGrey		=	\Top()\IsGrey		:	\DefGreyMode	=	\Top()\DefGreyMode
			\IsInvert	=	\Top()\IsInvert	:	\DefInvertMode	=	\Top()\DefInvertMode
			\IsFalse		=	\Top()\IsFalse		:	\DefFalseMode	=	\Top()\DefFalseMode
			\IsFilter	=	\Top()\IsFilter	:	\DefFilterMode	=	\Top()\DefFilterMode

			\IsAnimFrame	=	Bool(\Top()\DefAnimFrame)	; GIF animation?
			\DefAnimFrame	=	\Top()\DefAnimFrame	; frame
			\DefAnimDelay	=	\Top()\DefAnimDelay	; delay for gif-frames
			\DefAnimStart	=	\Top()\DefAnimStart	; anim start
			\DefAnimNumb	=	\Top()\DefAnimNumb	; #anim end (number)
			\IsAnimLoop		=	\Top()\IsAnimLoop		; ping/pong

			\IsAlpha		=	Bool(\Top()\DefAlpha<>100)	:	\DefAlpha	=	\Top()\DefAlpha	; %alpha

			\DefPale		=	\Top()\DefPale		; %pale
			\DefColorRGB=	\Top()\DefColorRGB	; colorize
			\DefClearRGB=	\Top()\DefClearRGB	:	\DefClearRange	=	\Top()\DefClearRange
			\DefShine	=	\Top()\DefShine	; shine
			\DefAngle	=	\Top()\DefAngle	; rotate
			\DefContrast=	\Top()\DefContrast

			\DefFlipMode=	\Top()\DefFlipMode	; FlipX/Y Horizontal / Vertical
			\DefZoomX	=	\Top()\DefZoomX	; zoom width
			\DefZoomY	=	\Top()\DefZoomY	; zoom height

			XorCrypt::SetPassword(GetGadgetText(#G_Password))

		Until	Image_Init(\Top()\File$)	=	#False	;, \Top()\PosX, \Top()\PosY)	=	#False	; Reset to setup?

		HideWindow(#W_MAIN,	0)	; MUST!
		SetActiveGadget(#G_TopList)

		\IsTopList	=	#False

	EndWith

EndProcedure
Procedure	Top_Remove(ID)

	; Remove top favorite from list

	If	ID	<	#Null	Or	ID	>=	ListSize(RS_Image\Top())	:	ProcedureReturn	:	EndIf

	With	RS_Image

		SelectElement(\Top(), ID)

		DeleteElement(\Top())
		RemoveGadgetItem(#G_TopList, ID)

		If	ListSize(\Top())	<=	ID
			ID	=	ListSize(\Top())	-	1
		EndIf

		If	ListSize(\Top())
			SelectElement(\Top(), ID)
			SetGadgetState(#G_TopList, ID)
			SetGadgetText(#G_TopTitle,	\Top()\Title$)
			SetGadgetText(#G_TopFile,	\Top()\File$)
		Else
			SetGadgetText(#G_TopTitle,	#Null$)
			SetGadgetText(#G_TopFile,	#Null$)
		EndIf

		SetActiveGadget(#G_TopList)

		\TopID	=	ID

	EndWith

EndProcedure
Procedure	Top_Rename(ID)

	; Rename top title in list

	If	ID	<	#Null	Or	ID	>=	ListSize(RS_Image\Top())	:	ProcedureReturn	:	EndIf

	With	RS_Image

		\TopID	=	ID

		SelectElement(\Top(), ID)

		\Top()\Title$	=	GetGadgetText(#G_TopTitle)

		SetGadgetItemText(#G_TopList, ID, \Top()\Title$, #TL_TITLE)
		SetActiveGadget(#G_TopList)

	EndWith

EndProcedure
Procedure	Top_Select(ID)

	; Select top favorite in list

	If	ID	<	#Null	Or	ID	>=	ListSize(RS_Image\Top())	:	ProcedureReturn	:	EndIf

	Protected	c	=	GetGadgetItemColor(#G_TopList, ID, #PB_Gadget_FrontColor)

	With	RS_Image

		\TopID	=	ID

		SelectElement(\Top(), ID)	; actualize infos

		SetGadgetText(#G_TopTitle,	\Top()\Title$)
		SetGadgetText(#G_TopFile,	\Top()\File$)
		SendMessage_(GadgetID(#G_TopFile), #EM_SETSEL, #MAX_PATH, -1)

		SetGadgetColor(#G_TopTitle,#PB_Gadget_FrontColor, c)

		If	StrStrI_(@\Top()\File$, @"://")	; HTTP?
			SetGadgetColor(#G_TopFile,	#PB_Gadget_FrontColor, #RGB_LINK)
		Else
			SetGadgetColor(#G_TopFile,	#PB_Gadget_FrontColor, c)
		EndIf

	EndWith

EndProcedure
Procedure	Top_Path(ID)

	If	ID	<	#Null	Or	ID	>=	ListSize(RS_Image\Top())	:	ProcedureReturn	:	EndIf

	With	RS_Image

		\TopID	=	ID

		SelectElement(\Top(), ID)	; actualize infos

		If	StrStrI_(@\Top()\File$, @":\")
			If	Tools::Browse(\Top()\File$)
				Delay(1000)
			Else
				Tools::InfoRequest("Error", "File not found!||" + \Top()\File$)
			EndIf
		EndIf

	EndWith

EndProcedure
;-
;- *** ANIM ***
Procedure	Anim_Zoom(ID, zw.f, zh.f)

	Protected	x, y

	If	zw	>	0
		x	=	WindowX(#W_IMAGE) + (WindowWidth(#W_IMAGE)	- zw) / 2
	Else
		x	=	#PB_Ignore
	EndIf
	If	zh	>	0
		y	=	WindowY(#W_IMAGE) + (WindowHeight(#W_IMAGE)	- zh) / 2
	Else
		y	=	#PB_Ignore
	EndIf

	ResizeWindow(#W_IMAGE, x, y, zw, zh)

	StartDrawing(WindowOutput(#W_IMAGE))
	DrawImage(ImageID(ID), 0, 0, OutputWidth(), OutputHeight())
	StopDrawing()

EndProcedure
Procedure	Anim_Show(File$, x=0, y=0, Time.q=0)

	If	IsImage(#I_MAIN)	=	#Null	:	ProcedureReturn	0	:	EndIf

	Protected	RetVal, iEvent, iMenu, iKey, iPause, iPingPong, iLoop, i, w, h, iCount, iStart, iEnd, iFrame
	Protected	t$, t.q, xa, ya, wz.f, hz.f, xp.f, yp.f, IsTimeClose, iFlags

	;Get width and height of AnimGIF
	w	=	ImageWidth(#I_MAIN)
	h	=	ImageHeight(#I_MAIN)
	iCount	=	ImageFrameCount(#I_MAIN)

	With	RS_Image

		; not supported in anim
		\DefAngle	=	0	; no rotation!
		\DefAlpha	=	100; no alpha!
		\IsBorder	=	0	; no border
		\DefBorder	=	0
		\IsClear		=	0	; no transparency!
		\IsCut		=	0	; no cut (by color)
		\IsShadow	=	0

		If	\IsAnimStart	; startframe
			iStart	=	\DefAnimStart
		EndIf
		If	\IsAnimNumb	; endframe
			iCount	=	Tools::Min(iCount, \DefAnimStart	+	\DefAnimNumb)
		EndIf

		Image_Flip(#I_MAIN, \DefFlipMode)

		iEnd	=	iCount	-	1	; endframe

		If	\DefZoomX	<=	0	:	\DefZoomX	=	1.0	:	EndIf
		If	\DefZoomY	<=	0	:	\DefZoomY	=	1.0	:	EndIf

		w	*	\DefZoomX
		h	*	\DefZoomY

	EndWith

	SetMenuItemState(#MNU_ANIM, #M_Time,	RS_Prefs\IsClose)
	SetMenuItemState(#MNU_ANIM, #M_Pause,	#Null)

	iPingPong	=	Bool(RS_Image\IsAnimLoop	&	#PB_Checkbox_Checked)	; Ping/Pong?
	iLoop			=	iPingPong
	SetMenuItemState(#MNU_ANIM, #M_PingPong, iPingPong)

	OpenWindow(#W_IMAGE, x, y, w, h, "", #PB_Window_BorderLess|#PB_Window_Invisible|(#PB_Window_ScreenCentered*Bool(x+y=0)))

	StickyWindow(#W_IMAGE, 1)
	HideWindow(#W_IMAGE, 0)
	SetActiveWindow(#W_IMAGE)

	; First frame
	iFrame	=	iStart
	SetImageFrame(#I_MAIN, iFrame)	; startframe
	StartDrawing(WindowOutput(#W_IMAGE))
	DrawImage(ImageID(#I_MAIN), 0, 0, OutputWidth(), OutputHeight())
	;StretchBlt_(*hDC, #Null, #Null, OutputWidth(), OutputHeight(), *hDC, 0, 0, ImageWidth(#I_MAIN), ImageHeight(#I_MAIN), #SRCCOPY)
	StopDrawing()

	wz	=	0.8	/	ImageWidth(#I_MAIN)
	hz	=	0.8	/	ImageHeight(#I_MAIN)

	t	=	ElapsedMilliseconds()	+	GetImageFrameDelay(#I_MAIN)

	AddGadgetItem(#G_ImageInfo, -1, "Done:     "	+	Tools::StrTime(ElapsedMilliseconds() - Time, 1))
	Menu_TimerOff(#MNU_ANIM)

	I_STATE("OK")

	If	RS_Prefs\IsHide	:	HideWindow(#W_MAIN, 1)	:	EndIf

	; Blink?
	While	RS_Prefs\IsBlink
		HideWindow(#W_IMAGE, 1)	:	Delay(50)
		HideWindow(#W_IMAGE, 0)
		StartDrawing(WindowOutput(#W_IMAGE))
		DrawImage(ImageID(#I_MAIN), 0, 0, OutputWidth(), OutputHeight())
		StopDrawing()
		Delay(50)
		RS_Prefs\IsBlink	-	1
	Wend

	Time	=	ElapsedMilliseconds()	+	1000

	With	RS_Image

		Repeat

			iEvent	=	WindowEvent()

			;*****************************************************************************
			;{ Anim Menu & Mouse-Resize }
			Select	iEvent
				Case	#PB_Event_RightClick

					If	GetMenuItemState(#MNU_ANIM, #M_Time)
						Menu_TimerOn(#MNU_ANIM)
					EndIf

					DisplayPopupMenu(#MNU_ANIM, WindowID(#W_IMAGE))

				Case	#PB_Event_Menu

					iMenu	=	EventMenu()

					Select	iMenu

						Case	#M_Quit	:	Break
						Case	#M_Time	:	iKey	=	#VK_T

						Case	#M_FlipH	:	iKey	=	#VK_H
						Case	#M_FlipV	:	iKey	=	#VK_V

						Case	#M_PingPong	:	iKey	=	#VK_M

						Case	#M_Size0	; original size 100%
							\DefZoomX	=	1.01
							\DefZoomY	=	1.01
							iKey	=	#VK_OEM_MINUS

						Case	#M_SizeH1 To #M_SizeL6
							i	=	Val(GetMenuItemText(#MNU_ANIM, iMenu))
							\DefZoomX	+	0.01	*	i	+	0.01
							\DefZoomY	+	0.01	*	i	+	0.01
							iKey	=	#VK_OEM_MINUS

						Case	#M_Reset	:	iKey	=	#VK_RETURN

						Case	#M_Copy	:	iKey	=	#VK_C
						Case	#M_Top	:	iKey	=	#VK_F

						Case	#M_Pause	:	iKey	=	#VK_P

						Case	#M_SavePNG	:	iKey	=	#VK_S

						Default
							iKey	=	-1
					EndSelect

					iEvent	=	#WM_KEYDOWN

				Case #WM_SYSKEYDOWN	; resize anim with alt & lmb

					xa	=	WindowMouseX(#W_IMAGE)
					ya	=	WindowMouseY(#W_IMAGE)

					If	xa	>	0	And	ya	>	0
						Repeat
							Select	WindowEvent()
								Case	#Null
									Delay(15)

								Case	#WM_LBUTTONUP, #WM_SYSKEYUP
									Break

								Default	; *** Resize / zoom with ALT + LMB ***

									If	GetAsyncKeyState_(#VK_LBUTTON)	&	$8000

										x	=	WindowMouseX(#W_IMAGE)
										y	=	WindowMouseY(#W_IMAGE)

										If	(x	>	0	And	y	>	0)	And	(xa	<>	x	Or	ya	<>	y)

											xp	=	(wz	*	(x - xa)	*	0.4)
											yp	=	(hz	*	(y - ya)	*	0.4)

											\DefZoomX	+	xp
											\DefZoomY	+	yp

											Anim_Zoom(#I_MAIN, w * \DefZoomX, h * \DefZoomY)

											xa	=	x
											ya	=	y

										EndIf
									EndIf

							EndSelect
						ForEver
					EndIf

					iKey		=	#Null
					iEvent	=	#Null

				Case	#WM_LBUTTONDOWN
					SendMessage_(WindowID(#W_IMAGE), #WM_NCLBUTTONDOWN, #HTCAPTION, 0)

				Case	#WM_KEYDOWN
					iKey	=	EventwParam()

				Case	#WM_MOUSEWHEEL
					iEvent	=	#WM_KEYDOWN
					If MouseWheelDelta()	>	0
						\DefZoomX	+	0.02
						\DefZoomY	+	0.02
						iKey	=	#VK_OEM_PLUS	; down
					Else
						\DefZoomX	-	0.02
						\DefZoomY	-	0.02
						iKey	=	#VK_OEM_MINUS	; up
					EndIf

			EndSelect
			;}
			;*****************************************************************************

			Select	iEvent

				Case	#Null
					;****************************************************************************
					;{ Draw Anim GIF / Startframe -> #Number }
					If	ElapsedMilliseconds()	>=	t	And	iPause=0
						If	iPingPong
							iFrame	+	iLoop
							If	iFrame	>	iEnd
								iLoop	=	-1
								iFrame		=	iEnd	-	1
							ElseIf	iFrame	<	iStart
								iLoop	=	1
								iFrame		=	iStart	+	1
							EndIf
						Else
							iFrame	+	1	:	If	iFrame	>	iEnd	:	iFrame	=	iStart	:	EndIf
						EndIf

						SetImageFrame(#I_MAIN, iFrame)
						StartDrawing(WindowOutput(#W_IMAGE))
						DrawImage(ImageID(#I_MAIN), 0, 0, OutputWidth(), OutputHeight())
						If	RS_Image\IsFrameNumber
							DrawingFont(FontID(#FNT_INFO))
							t$	=	Str(iFrame)
							DrawText(OutputWidth() - TextWidth(t$), OutputHeight() - TextHeight(t$), t$, #White, #Black)
						EndIf
						StopDrawing()
						t	=	ElapsedMilliseconds()	+	GetImageFrameDelay(#I_MAIN)
					Else
						Delay(8)
						If	RS_Prefs\IsClose	And	ElapsedMilliseconds()	>	RS_Prefs\IsClose	; timeclose
							If	RS_PW\IsPWFreeAuto
								XorCrypt::SetPassword(#Null$)
								SetGadgetText(#G_Password, #Null$)
							EndIf
							Break
						EndIf
					EndIf
					;}
					;****************************************************************************

				Case  #WM_KEYDOWN
					;*****************************************************************************
					;{ Anim Key }
					Select	iKey

						Case	#VK_H
							\DefFlipMode	!	#Flag_FlipX	:	Image_Flip(#I_MAIN, #Flag_FlipX)
						Case	#VK_V
							\DefFlipMode	!	#Flag_FlipY	:	Image_Flip(#I_MAIN, #Flag_FlipY)

						Case	#VK_OEM_PLUS
							If	Tools::MinF(w * (\DefZoomX + 0.01), \MaxWidth)	<=	\MaxWidth	And	Tools::MinF(h * (\DefZoomY + 0.01), \MaxHeight)	<=	\MaxHeight
								\DefZoomX	+	0.01
								\DefZoomY	+	0.01
								Anim_Zoom(#I_MAIN, w * \DefZoomX, h * \DefZoomY)
							EndIf

						Case	#VK_OEM_MINUS
							If	Tools::MaxF(w * (\DefZoomX - 0.01), \MinWidth)	>=	\MinWidth	And	Tools::MaxF(h * (\DefZoomY - 0.01), \MinHeight)	>=	\MinHeight
								\DefZoomX	-	0.01
								\DefZoomY	-	0.01
								Anim_Zoom(#I_MAIN, w * \DefZoomX, h * \DefZoomY)
							EndIf

						Case	#VK_DOWN	; vertical +
							If	Tools::MinF(h * (\DefZoomY + 0.05), \MaxHeight)	<=	\MaxHeight
								\DefZoomY	+	0.05
								Anim_Zoom(#I_MAIN, #PB_Ignore, h * \DefZoomY)
							EndIf
						Case	#VK_UP	; vertical -
							If	Tools::MaxF(h * (\DefZoomY - 0.05), \MinHeight)	>=	\MinHeight
								\DefZoomY	-	0.05
								Anim_Zoom(#I_MAIN, #PB_Ignore, h * \DefZoomY)
							EndIf
						Case	#VK_RIGHT	; horizontal +
							If	Tools::MinF(w * (\DefZoomX + 0.05), \MaxWidth)	<=	\MaxWidth
								\DefZoomX	+	0.05
								Anim_Zoom(#I_MAIN, w * \DefZoomX, #PB_Ignore)
							EndIf
						Case	#VK_LEFT	; horizontal -
							If	Tools::MaxF(w * (\DefZoomX - 0.05), \MinWidth)	>=	\MinWidth
								\DefZoomX	-	0.05
								Anim_Zoom(#I_MAIN, w * \DefZoomX, #PB_Ignore)
							EndIf

						Case	#VK_C	; *** Clipboard ***

							If	RS_Prefs\IsAlias
								iFlags	=	#PB_Image_TransparentBlack
							Else
								iFlags	=	#PB_Image_Transparent
							EndIf

							i	=	CreateImage(#PB_Any, WindowWidth(#W_IMAGE), WindowHeight(#W_IMAGE), 32, iFlags)
							If	i
								If	StartDrawing(ImageOutput(i))
									DrawImage(ImageID(#I_MAIN), 0, 0, OutputWidth(), OutputHeight())
									StopDrawing()
									HideWindow(#W_IMAGE, 1)	; blink
									SetClipboardImage(i)
									Clip_Add(i)
									Delay(100)
									HideWindow(#W_IMAGE, 0)
									If	iPause	; must redraw if paused
										StartDrawing(WindowOutput(#W_IMAGE))
										DrawImage(ImageID(#I_MAIN), 0, 0, OutputWidth(), OutputHeight())
										StopDrawing()
									EndIf
								EndIf
								FreeImage(i)
							EndIf

						Case	#VK_F	; Top-Favorites

							If	Top_Add(File$)
								\TopID	=	#Null
								Top_Update()
								Tools::InfoRequest("Favorites", "Animation added to favorites!")
							Else
								Tools::InfoRequest("Favorites", "Animation already exist in favorites!")
							EndIf

						Case	#VK_P
							iPause	!	1
							SetMenuItemState(#MNU_ANIM, #M_Pause, iPause)

						Case	#VK_M
							iPingPong	!	1
							iLoop	=	iPingPong
							SetMenuItemState(#MNU_ANIM, #M_PingPong, iPingPong)

						Case	#VK_S

							If	RS_Prefs\IsAlias
								iFlags	=	#PB_Image_TransparentBlack
							Else
								iFlags	=	#PB_Image_Transparent
							EndIf

							i	=	CreateImage(#PB_Any, WindowWidth(#W_IMAGE), WindowHeight(#W_IMAGE), 32, iFlags)
							If	i
								If	StartDrawing(ImageOutput(i))
									DrawImage(ImageID(#I_MAIN), 0, 0, OutputWidth(), OutputHeight())
									StopDrawing()
									Image_Save(i)
								EndIf
								FreeImage(i)
							EndIf

						Case	#VK_RETURN	; *** Defaults ***

							RetVal	=	#True
							Break

						Case	#VK_T	; Timelimit
							If	RS_Prefs\IsClose
								IsTimeClose			=	RS_Prefs\IsClose
								RS_Prefs\IsClose	=	0
								Menu_TimerOff(#MNU_ANIM)
							ElseIf	IsTimeClose
								RS_Prefs\IsClose	=	IsTimeClose
							Else
								RS_Prefs\IsClose	=	ElapsedMilliseconds()	+	#T_CLOSE	*	1000
							EndIf
							SetMenuItemState(#MNU_ANIM, #M_Time, RS_Prefs\IsClose)

						Case	#K_EXIT	; [Q]
							Break
					EndSelect
					;}
					;*****************************************************************************

				Default

					If	GetAsyncKeyState_(#K_EXIT)	&	$8000
						Break
					ElseIf	RS_Prefs\IsESC	And	GetAsyncKeyState_(#VK_ESCAPE)	&	$8000
						Break
					EndIf

			EndSelect

		Until iEvent = #PB_Event_CloseWindow
	EndWith

	FreeImage(#I_MAIN)
	CloseWindow(#W_IMAGE)

	ProcedureReturn	RetVal

EndProcedure

Procedure	Image_Clone(Image1, Image2)

	If	IsImage(Image1)	=	0	:	ProcedureReturn	#False	:	EndIf

	Protected	w=ImageWidth(Image1), h=ImageHeight(Image1)
	Protected	iFlags

	If	RS_Prefs\IsAlias
		iFlags	=	#PB_Image_TransparentBlack
	Else
		iFlags	=	#PB_Image_Transparent
	EndIf

	If	Image2	<=	#PB_Any
		Image2	=	CreateImage(#PB_Any, w, h, 32, iFlags)
	ElseIf	IsImage(Image2)	=	0
		CreateImage(Image2, w, h, 32, iFlags)
	ElseIf	w	<>	ImageWidth(Image2)	Or	h	<>	ImageHeight(Image2)
		ResizeImage(Image2, w, h)
	EndIf

	StartDrawing(ImageOutput(Image2))
	DrawingMode(#PB_2DDrawing_AllChannels)
	DrawImage(ImageID(Image1), 0, 0)
	StopDrawing()

	ProcedureReturn	Image2

EndProcedure
Procedure	Image_Save(ID)

	If	IsImage(ID)	<=	#Null	:	ProcedureReturn	:	EndIf

	Static	File$, Pattern
	Protected	Format, i$

	If	File$	=	""	:	File$	=	GetCurrentDirectory()	:	EndIf

	i$ = SaveFileRequester("Save as PNG/JPG/BMP image", File$, "PNG-Image (*.png)|*.png|JPG-Image (*.jpg)|*.jpg;*.jpeg|BMP-Image (*.bmp)|*.bmp", Pattern)

	If	i$	=	""	:	ProcedureReturn	:	EndIf

	File$		=	i$
	Pattern	=	SelectedFilePattern()

	Select	Pattern
		Case	0	:	Format	=	#PB_ImagePlugin_PNG	:	i$	=	"png"
		Case	1	:	Format	=	#PB_ImagePlugin_JPEG	:	i$	=	"jpg"
		Default	:	Format	=	#PB_ImagePlugin_BMP	:	i$	=	"bmp"
	EndSelect

	File$	=	GetPathPart(File$)	+	GetFilePart(File$, #PB_FileSystem_NoExtension)	+	"."	+	i$	; png/jpg/bmp

	i$	=	UCase(i$)

	If	FileSize(File$)	>	#Null	And	Tools::InfoRequest("Save", File$ + "||already exist, overwrite?", "Yes;No") <> 0
		ProcedureReturn
	EndIf

	If	SaveImage(ID, File$, Format)
		Tools::InfoRequest("Saved", File$ + "||File saved successfully as " + i$ + " image.")
	Else
		Tools::InfoRequest("Error", File$ + "||Failed to save as " + i$ + " image!")
	EndIf

EndProcedure
Procedure	Image_Colors(ID)

	Protected	c, n

	Protected	*m	=	AllocateMemory($00FFFFFF/7)
	Protected	*p.ASCII, *b.LONG, *f

	StartDrawing(ImageOutput(ID))

	*b	=	DrawingBuffer()
	*f	=	*b	+	DrawingBufferPitch()	*	OutputHeight()

	While	*b	<	*f

		c	=	*b\l	&	$00FFFFFF

		*p	=	*m	+	c	>>	3

		If	*p\a	 & 1 << (c & 7) = 0

			*p\a	 | 1 << (c & 7)

			n	+	1

		EndIf

		*b	+	SizeOf(Long)

	Wend

	StopDrawing()

	FreeMemory(*m)

	ProcedureReturn	n

EndProcedure
Procedure	Image_Depth(Colors)

	Protected	i

	For	i	=	1	To	62	; max.
		If	Colors	<=	1	<<	i
			Colors	=	i
			Break
		EndIf
	Next

	ProcedureReturn Colors

EndProcedure
Procedure	Image_Encode(ID, Depth=8, Flags=0)

	If	IsImage(ID)	=	0	:	ProcedureReturn	#Null	:	EndIf

	Protected	Tmp, *Image

	If	Flags
		Flags	=	#PB_Image_FloydSteinberg
	EndIf

	Depth	=	Tools::Min(8, Tools::Max(1, Depth))

	*Image	=	EncodeImage(ID, #PB_ImagePlugin_PNG, Flags, Depth)

	If	*Image

		Tmp	=	GDIP::Catch(#PB_Any, *Image, MemorySize(*Image), RS_Prefs\IsAlias)

		StartDrawing(ImageOutput(ID))
		DrawingMode(#PB_2DDrawing_CustomFilter)
		CustomFilterCallback(@Blt_Alpha())
		DrawImage(ImageID(Tmp), 0, 0)
		StopDrawing()

		FreeImage(Tmp)
		FreeMemory(*Image)

	EndIf

	ProcedureReturn	Image_Colors(ID)

EndProcedure
Procedure	Image_Brute(ID, Flags)

	If	IsImage(ID)	=	0	:	ProcedureReturn	#False	:	EndIf

	Protected	nColors.d = Image_Colors(ID)
	Protected	c.d = nColors, nLoop, *Image, Tmp, n.d

	If	Flags
		Flags	=	#PB_Image_FloydSteinberg
	EndIf

	Protected	Time	=	ElapsedMilliseconds()

	While	nLoop	<	#E_LOOP

		nLoop	+	1

		I_INFO("Brute encoded progress #" + Str(#E_LOOP - nLoop) + ": " + Str(c) + " of " + Str(nColors) + " colors (" + StrD(100.0 / nColors * c, 3) + "%)")
		I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		While	WindowEvent()	:	Wend	:	Delay(15)

		*Image	=	EncodeImage(ID, #PB_ImagePlugin_PNG, Flags, 8)

		If	*Image

			Tmp	=	GDIP::Catch(#PB_Any, *Image, MemorySize(*Image), RS_Prefs\IsAlias)

			If	IsImage(Tmp)

				n	=	Image_Colors(Tmp)

				If	n	<	c

					c		=	n
					nLoop	=	#Null

					StartDrawing(ImageOutput(ID))
					DrawingMode(#PB_2DDrawing_CustomFilter)
					CustomFilterCallback(@Blt_Alpha())
					DrawImage(ImageID(Tmp), 0, 0)
					StopDrawing()

				EndIf

				FreeImage(Tmp)

			EndIf

			FreeMemory(*Image)

		EndIf

	Wend

	I_INFO("Final brute encoded: " + Str(c) + " colors (" + Tools::StrTime(ElapsedMilliseconds() - Time, 1) + ")")

	ProcedureReturn	c

EndProcedure
Procedure	Image_Shift(ID, bMask=%01111111)	; BitShiftEncode

	If	IsImage(ID)	=	0	Or	bMask	<	%1	:	ProcedureReturn	#False	:	EndIf

	Protected	*p.Long, *f
	Protected	i, c
	Protected	r, g, b

	bMask	&	%01111111

	c	=	$FF	!	bMask
	c	=	$FF000000	|	c	<<	16	|	c	<<	8	|	c

	StartDrawing(ImageOutput(ID))

	*p	=	DrawingBuffer()
	*f	=	*p	+	DrawingBufferPitch()	*	OutputHeight()

	While	*p	<	*f

		If	*p\l	&	$FF000000	; Alpha (1-255)?

			*p\l	&	c

			r	=	*p\l			&	$FF	:	If	r	:	r	|	bMask	:	EndIf
			g	=	*p\l	>>	8	&	$FF	:	If	g	:	g	|	bMask	:	EndIf
			b	=	*p\l	>>16	&	$FF	:	If	b	:	b	|	bMask	:	EndIf

			*p\l	&	$FF000000	|	b	<<	16	|	g	<<	8	|	r

		Else

			*p\l	=	0	; Clear ABGR color

		EndIf

		*p	+	SizeOf(Long)

	Wend

	StopDrawing()

	ProcedureReturn	Image_Colors(ID)

EndProcedure
Procedure	Image_Clear(ID, Color.l, Factor.f=0)

	If	IsImage(ID)	=	0	:	ProcedureReturn	#False	:	EndIf

	Protected	*p.Long, *f, c
	Protected	r, r_min, r_max, g, g_min, g_max, b, b_min, b_max

	Factor	*	0.01	; %

	r_min	=	M_RED(Color)	:	r_max	=	Tools::Min(255, r_min + (r_min * Factor))
	g_min	=	M_GREEN(Color)	:	g_max	=	Tools::Min(255, g_min + (g_min * Factor))
	b_min	=	M_BLUE(Color)	:	b_max	=	Tools::Min(255, b_min + (b_min * Factor))

	StartDrawing(ImageOutput(ID))

	*p	=	DrawingBuffer()
	*f	=	*p	+	DrawingBufferPitch()	*	OutputHeight()

	While	*p	<	*f

		If	*p\l	&	$FF000000	; Alpha (1-255)?

			r	=	M_BLUE(*p\l)	; r=b important!
			g	=	M_GREEN(*p\l)
			b	=	M_RED(*p\l)

			If	(r>=r_min	And	r<=r_max)	And	(g>=g_min	And	g<=g_max)	And	(b>=b_min	And	b<=b_max)
				*p\l	=	0
				c	+	1
			EndIf

		Else

			*p\l	=	0

		EndIf

		*p	+	SizeOf(Long)

	Wend

	StopDrawing()

	ProcedureReturn	c

EndProcedure
Procedure	Image_Form(ID, Mode=0)

	If	IsImage(ID)	=	#Null	:	ProcedureReturn	#False	:	EndIf

	Protected	Image, w=ImageWidth(ID), h=ImageHeight(ID), r
	Protected	iFlags

	If	RS_Prefs\IsAlias
		iFlags	=	#PB_Image_TransparentBlack
	Else
		iFlags	=	#PB_Image_Transparent
	EndIf

	Image	=	CreateImage(#PB_Any, w, h, 32, iFlags)
	If	Image	=	0	:	ProcedureReturn	#False	:	EndIf

	StartDrawing(ImageOutput(Image))
	FrontColor($FF00FF)
	Select	Mode
		Case	1
			Ellipse(w * 0.5, h * 0.5, w * 0.5 - 1, h * 0.5 - 1)
		Default	; 0
			If	w	<	h
				r	=	w
			Else
				r	=	h
			EndIf
			Circle(w * 0.5, h * 0.5, r * 0.5 - 1)
	EndSelect
	DrawingMode(#PB_2DDrawing_CustomFilter)
	CustomFilterCallback(@Blt_Form())
	DrawAlphaImage(ImageID(ID), 0, 0)
	StopDrawing()

	Image_Clone(Image, ID)

	FreeImage(Image)

	ProcedureReturn	#True

EndProcedure
Procedure	Image_Cut(ID, RGB.l=0, Mode=0)

	If	IsImage(ID)	=	#Null	:	ProcedureReturn	0	:	EndIf

	Protected	Image, x, y, xs, ys, xw, yh, c.l

	StartDrawing(ImageOutput(ID))
	DrawingMode(#PB_2DDrawing_AllChannels)

; 	If	Flags
; 		RGB	=	Point(0, 0)
; 	EndIf

	xw	=	OutputWidth()	-	1
	yh	=	OutputHeight()	-	1

	For	x	=	xs	To	xw
		For	y	=	ys	To	yh
			c	=	Point(x, y)
			If	(Mode	=	0	And	c	<>	RGB)	Or	(Mode	=	1	And	c	=	RGB)
				xs	=	x
				Break	2
			EndIf
		Next
	Next
	For	y	=	ys	To	yh
		For	x	=	xs	To	xw
			c	=	Point(x, y)
			If	(Mode	=	0	And	c	<>	RGB)	Or	(Mode	=	1	And	c	=	RGB)
				ys	=	y
				Break	2
			EndIf
		Next
	Next

	For	x	=	xw	To	xs	Step	-1
		For	y	=	yh	To	ys	Step	-1
			c	=	Point(x, y)
			If	(Mode	=	0	And	c	<>	RGB)	Or	(Mode	=	1	And	c	=	RGB)
				xw	=	x
				Break	2
			EndIf
		Next
	Next
	For	y	=	yh	To	ys	Step	-1
		For	x	=	xw	To	xs	Step	-1
			c	=	Point(x, y)
			If	(Mode	=	0	And	c	<>	RGB)	Or	(Mode	=	1	And	c	=	RGB)
				yh	=	y
				Break	2
			EndIf
		Next
	Next

	Image	=	GrabDrawingImage(#PB_Any, xs, ys, xw - xs + 1, yh - ys + 1)

	StopDrawing()

	Image_Clone(Image, ID)

	FreeImage(Image)

	ProcedureReturn	1

EndProcedure
Procedure	Image_Show(ID, Alpha=255, x=0, y=0)	; Transparent

	If	IsImage(ID)	=	#Null	:	ProcedureReturn	#False	:	EndIf

	Protected	sz.SIZE, Blend.BLENDFUNCTION, ContextOffset.POINT
	Protected	*hW, *hDC

	If	Alpha	<=	#Null	Or	Alpha	>	255	:	Alpha	=	255	:	EndIf

	sz\cx	=	ImageWidth(ID)
	sz\cy	=	ImageHeight(ID)

	If	RS_Image\x	Or	RS_Image\y
		x	=	RS_Image\x
		y	=	RS_Image\y
	ElseIf	IsWindow(#W_IMAGE)
		x	=	WindowX(#W_IMAGE)
		y	=	WindowY(#W_IMAGE)
	EndIf

	If	x	+	sz\cx	<	0	Or	y	+	sz\cy	<	0	:	x	=	0	:	y	=	0	:	EndIf	; pos-correction after reset

	*hW	=	OpenWindow(#W_IMAGE, x, y, sz\cx, sz\cy, #Null$, #PB_Window_BorderLess|#PB_Window_Invisible|#PB_Window_NoGadgets|(#PB_Window_ScreenCentered * Bool(x+y=0)))

	SetWindowLongPtr_(*hW, #GWL_EXSTYLE, GetWindowLongPtr_(*hW, #GWL_EXSTYLE)|#WS_EX_LAYERED|#WS_EX_TOOLWINDOW)

	*hDC	=	StartDrawing(ImageOutput(ID))
	Blend\SourceConstantAlpha	=	Alpha
	Blend\AlphaFormat	=	#AC_SRC_ALPHA
	UpdateLayeredWindow_(*hW, 0, 0, @sz, *hDC, @ContextOffset, 0, @Blend, (#ULW_ALPHA) * Bool(OutputDepth()>24))
	If	RS_Image\IsClear	; Transparent color?
		UpdateLayeredWindow_(*hW, 0, 0, @sz, *hDC, @ContextOffset, RS_Image\DefClearRGB, @Blend, #ULW_COLORKEY)
	EndIf
	StopDrawing()

	HideWindow(#W_IMAGE, 0)
	StickyWindow(#W_IMAGE, 1)
	SetActiveWindow(#W_IMAGE)

	ProcedureReturn	#True

EndProcedure
Procedure	Image_Flip(ID, Flags)

	; Flip Image or GIF horizontal & vertical

	SetMenuItemState(#MNU_SHOW, #M_FlipH, 0)	:	SetMenuItemState(#MNU_SHOW, #M_FlipV, 0)
	SetMenuItemState(#MNU_ANIM, #M_FlipH, 0)	:	SetMenuItemState(#MNU_ANIM, #M_FlipV, 0)

	If	Flags	=	#Null	Or	IsImage(ID)	=	#Null	:	ProcedureReturn	0	:	EndIf

	Protected	*hDC, w, h, i, f

	f	=	GetImageFrame(ID)

	Repeat

		SetImageFrame(ID, i)	; AnimFrames?

		*hDC	=	StartDrawing(ImageOutput(ID))

		w	=	OutputWidth()
		h	=	OutputHeight()

		If	Flags	&	#Flag_FlipX
			StretchBlt_(*hDC, w-1, #Null, -w, h, *hDC, #Null, #Null, w, h, #SRCCOPY)
		EndIf

		If	Flags	&	#Flag_FlipY
			StretchBlt_(*hDC, #Null, h-1, w ,-h, *hDC, #Null, #Null, w, h, #SRCCOPY)
		EndIf

		StopDrawing()

		i	+	1

	Until	i	>=	ImageFrameCount(ID)	; more AnimFrames?

	SetImageFrame(ID, f)

	If	Bool(ImageFrameCount(ID)>1)	; 0 = ImageMenu / 1 = AnimMenu
		i	=	#MNU_ANIM
	Else
		i	=	#MNU_SHOW
	EndIf
	SetMenuItemState(i, #M_FlipH, Bool(RS_Image\DefFlipMode & #Flag_FlipX))	; not Flags cause
	SetMenuItemState(i, #M_FlipV, Bool(RS_Image\DefFlipMode & #Flag_FlipY))	; only FlipX OR FlipY!

	ProcedureReturn	1

EndProcedure
Procedure	Image_Zoom(ID, zx.f, zy.f, Mode=#PB_Image_Smooth)

	If	IsImage(ID)	=	#Null	Or	ImageFrameCount(ID)	>	1	:	ProcedureReturn	0	:	EndIf	; Multiframe (GIF) ?

	If	zx	>	0	And	zy	>	0	And	zx	<>	1.0	Or	zy	<>	1.0

		Protected	x.f	=	ImageWidth(ID)
		Protected	y.f	=	ImageHeight(ID)
		Protected	n, p.f, w.f, h.f

		x	*	zx	:	w	=	x
		y	*	zy	:	h	=	y

		If	Int(x)	<>	ImageWidth(ID)	Or	Int(y)	<>	ImageHeight(ID)

			Mode	=	Bool(Mode & #PB_ListIcon_Checked)	*	#PB_Image_Raw

			With	RS_Image
				If	x	<	\MinWidth	:	w	=	\MinWidth	:	n	=	1	:	EndIf
				If	y	<	\MinHeight	:	h	=	\MinHeight	:	n	=	1	:	EndIf
				If	RS_Prefs\IsLimit
					If	x	>	\MaxWidth	:	w	=	\MaxWidth	:	n	=	1	:	EndIf
					If	y	>	\MaxHeight	:	h	=	\MaxHeight	:	n	=	1	:	EndIf
				Else
					n	=	1
				EndIf
			EndWith

			If	n
				If	x	>	y
					p	=	(100.0 / x) * w
				Else
					p	=	(100.0 / y) * h
				EndIf
				x	=	((x * p) / 100)
				y	=	((y * p) / 100)
			EndIf

			With	RS_Image
				x	=	Tools::MaxF(x, \MinWidth)
				y	=	Tools::MaxF(y, \MinHeight)
				If	RS_Prefs\IsLimit
					x	=	Tools::MinF(x, \MaxWidth)
					y	=	Tools::MinF(y, \MaxHeight)
				EndIf
			EndWith

			ResizeImage(ID, Int(x), Int(y), Mode)

		EndIf
	EndIf

	ProcedureReturn	1

EndProcedure
Procedure	Image_Rotate(ID, Angle.d, Mode=0)

	If	IsImage(ID)	=	0	Or	Angle	=	0	:	ProcedureReturn	:	EndIf

	Protected	iFlags

	If	RS_Prefs\IsAlias
		iFlags	=	#PB_Image_TransparentBlack
	Else
		iFlags	=	#PB_Image_Transparent
	EndIf

	Protected	i_w	=	ImageWidth(ID)
	Protected	i_h	=	ImageHeight(ID)
	Protected	i_s	=	Round(Sqr(i_w * i_w + i_h * i_h), #PB_Round_Up)

	Protected	Image	=	CreateImage(#PB_Any, i_s, i_s, 32, iFlags)

	If	Image	And	IsImage(Image)

		StartVectorDrawing(ImageVectorOutput(Image))
		RotateCoordinates(VectorOutputWidth() * 0.5, VectorOutputHeight() * 0.5, Angle)
		MovePathCursor((VectorOutputWidth() - i_w) * 0.5, (VectorOutputHeight() - i_h) * 0.5)
		DrawVectorImage(ImageID(ID))
		StopVectorDrawing()

		Image_Clone(Image, ID)
		FreeImage(Image)

		;Image_Cut(ID)

	EndIf

EndProcedure
Procedure	Image_Ghost(ID, Percent=16, IsContour=1, IsL=1, IsR=1, IsT=1, IsB=1)

	If	IsImage(ID)	=	#Null	:	ProcedureReturn	0	:	EndIf

	Protected	a_step.f, a.f, xe, ye, tx, ty, i_w, i_h, x, y, xp, yp, i, n

	xe	=	ImageWidth(ID)	*	0.01	*	Percent
	ye	=	ImageHeight(ID)*	0.01	*	Percent

	If	(IsT+IsB)	And	(IsL+IsR)
		If	ye	<	xe	:	xe	=	ye	:	Else	:	ye	=	xe	:	EndIf
	EndIf

	StartDrawing(ImageOutput(ID))
	DrawingMode(#PB_2DDrawing_AllChannels);AlphaChannel)

	i_w	=	OutputWidth()	-	1
	i_h	=	OutputHeight()	-	1

	xe	=	Tools::Min(i_w, xe)
	ye	=	Tools::Min(i_h, ye)

	; *** Left & Right ***
	a_step	=	255.0	/	xe

	If	IsL	; Left
		If	IsContour
			For	y	=	0	To	i_h
				For	x	=	0	To	i_w
					If	M_IsALPHA(Point(x, y))
						a	=	#Null
						tx	=	x	+	xe
						For	xp	=	x	To	tx
							a	+	a_step
							If	xp	<=	i_w	And	a	<=	255.0
								i	=	Point(xp, y)	:	n	=	M_ALPHA(i)
								If	n	And	a	<	n
									Plot(xp, y, M_RGBA(M_RED(i), M_GREEN(i), M_BLUE(i), Int(a)))
								EndIf
							Else
								Break	2
							EndIf
						Next
					EndIf
				Next
			Next
		Else
			For	y	=	0	To	i_h
				a	=	#Null
				For	x	=	0	To	xe
					a	+	a_step	:	i	=	Point(x, y)	:	n	=	M_ALPHA(i)
					If	n	And	a	<	n
						Plot(x, y, M_RGBA(M_RED(i), M_GREEN(i), M_BLUE(i), Int(a)))
					EndIf
				Next
			Next
		EndIf
	EndIf
	;
	If	IsR	; Right
		If	IsContour
			For	y	=	0	To	i_h
				For	x	=	i_w	To	0	Step	-1
					If	M_IsALPHA(Point(x, y))
						a	=	#Null
						tx	=	x	-	xe
						For	xp	=	x	To	tx	Step	-1
							a	+	a_step
							If	xp	>=	#Null	And	a	<=	255.0
								i	=	Point(xp, y)	:	n	=	M_ALPHA(i)
								If	n	And	a	<	n
									Plot(xp, y, M_RGBA(M_RED(i), M_GREEN(i), M_BLUE(i), Int(a)))
								EndIf
							Else
								Break	2
							EndIf
						Next
					EndIf
				Next
			Next
		Else
			tx	=	OutputWidth()	-	xe
			For	y	=	0	To	i_h
				a	=	#Null
				For	x	=	i_w	To	tx	Step	-	1
					a	+	a_step	:	i	=	Point(x, y)	:	n	=	M_ALPHA(i)
					If	n	And	a	<	n
						Plot(x, y, M_RGBA(M_RED(i), M_GREEN(i), M_BLUE(i), Int(a)))
					EndIf
				Next
			Next
		EndIf
	EndIf

	; *** Top & Bottom ***
	a_step	=	255.0	/	ye

	If	IsT	; Top
		If	IsContour
			For	x	=	0	To	i_w
				For	y	=	0	To	i_h
					If	M_IsALPHA(Point(x, y))
						a	=	#Null
						ty	=	y	+	ye
						For	yp	=	y	To	ty
							a	+	a_step
							If	yp	<=	i_h	And	a	<=	255.0
								i	=	Point(x, yp)	:	n	=	M_ALPHA(i)
								If	n	And	a	<	n
									Plot(x, yp, M_RGBA(M_RED(i), M_GREEN(i), M_BLUE(i), Int(a)))
								EndIf
							Else
								Break	2
							EndIf
						Next
					EndIf
				Next
			Next
		Else
			For	x	=	0	To	i_w
				a	=	#Null
				For	y	=	0	To	ye
					a	+	a_step	:	i	=	Point(x, y)	:	n	=	M_ALPHA(i)
					If	n	And	a	<	n
						Plot(x, y, M_RGBA(M_RED(i), M_GREEN(i), M_BLUE(i), Int(a)))
					EndIf
				Next
			Next
		EndIf
	EndIf
	;
	If	IsB	; Bottom
		If	IsContour
			For	x	=	0	To	i_w
				For	y	=	i_h	To	0	Step	-1
					If	M_IsALPHA(Point(x, y))
						a	=	#Null
						ty	=	y	-	ye
						For	yp	=	y	To	ty	Step	-1
							a	+	a_step
							If	yp	>=	#Null	And	a	<=	255.0
								i	=	Point(x, yp)	:	n	=	M_ALPHA(i)
								If	n	And	a	<	n
									Plot(x, yp, M_RGBA(M_RED(i), M_GREEN(i), M_BLUE(i), Int(a)))
								EndIf
							Else
								Break	2
							EndIf
						Next
					EndIf
				Next
			Next
		Else
			ty	=	OutputHeight()	-	ye
			For	x	=	0	To	i_w
				a	=	#Null
				For	y	=	i_h	To	ty	Step	-	1
					a	+	a_step	:	i	=	Point(x, y)	:	n	=	M_ALPHA(i)
					If	n	And	a	<	n
						Plot(x, y, M_RGBA(M_RED(i), M_GREEN(i), M_BLUE(i), Int(a)))
					EndIf
				Next
			Next
		EndIf
	EndIf

	StopDrawing()

EndProcedure
Procedure	Image_False(ID, Mode=0)

	If	IsImage(ID)	=	#Null	Or	ImageFrameCount(ID)	>	1	:	ProcedureReturn	:	EndIf

	Protected	i, *f, r.f, g.f, b.f, rc, gc, bc
	Protected	*p.Long, *c.Long

	Protected	*cMap	=	AllocateMemory(256 * SizeOf(Long))

	*c	=	*cMap

	; Generate map of RGB False/Positive
	For	i	=	0	To	255

		r	=	Sin(i * 2 * #PI / 255.0 - #PI)
		g	=	Sin(i * 2 * #PI / 255.0 - #PI / 2)
		b	=	Sin(i * 2 * #PI / 255.0)

		rc	=	(r + 1) * 0.5 * 255.0
		gc	=	(g + 1) * 0.5 * 255.0
		bc	=	(b + 1) * 0.5 * 255.0

		Select	Mode
			Case	1	:	*c\l	=	rc<<16	|	bc<<8	|	gc
			Case	2	:	*c\l	=	gc<<16	|	rc<<8	|	bc
			Case	3	:	*c\l	=	gc<<16	|	bc<<8	|	rc
			Case	4	:	*c\l	=	bc<<16	|	gc<<8	|	rc
			Case	5	:	*c\l	=	bc<<16	|	rc<<8	|	gc
			Default	:	*c\l	=	rc<<16	|	gc<<8	|	bc	; Case	0	:	*c\l	=	rc<<16	|	gc<<8	|	bc
		EndSelect

		*c	+	SizeOf(Long)

	Next

	StartDrawing(ImageOutput(ID))

	*p	=	DrawingBuffer()
	*f	=	*p	+	DrawingBufferPitch()	*	OutputHeight()

	While	*p	<	*f

		*c	=	*cMap + ((M_RED(*p\l) + M_GREEN(*p\l) + M_BLUE(*p\l)) / 3) << 2

		If	*p\l	&	$FF000000
			;If	RS_Prefs\IsShadow	And	(*p\l	&	$00FFFFFF	=	0)
				;*p\l	=	$FF0000FF
			;Else	;If	*p\l	&	$FF000000
			If	RS_Prefs\IsShadow	=	0	Or	(*p\l	&	$00FFFFFF)
				*p\l	&	$FF000000	|	*c\l
			EndIf
		EndIf

		*p	+	SizeOf(LONG)

	Wend

	StopDrawing()

	FreeMemory(*cMap)

EndProcedure
Procedure	Image_Shaddow(ID, XOffset=8, YOffset=8, Lumen.f=16, Alpha=100)

; 	Lumen		=	Random(25,1)
; 	XOffset	=	Random(64)*(1-Random(1)*2)
; 	YOffset	=	Random(64)*(1-Random(1)*2)
; 	Alpha		=	Random(255,32)
; 	Debug	StrF(Lumen)	+ " / XO:" + Str(XOffset) + " / YO:" + Str(YOffset) + " / Alpha:" + Str(Alpha)

	If	IsImage(ID)	=	#Null	:	ProcedureReturn	#Null	:	EndIf

	Protected	w, h, i_w, i_h, Image, iFlags

	i_w	=	ImageWidth(ID)
	i_h	=	ImageHeight(ID)

	Lumen	*	0.01
	Alpha	*	2.55	:	Alpha	&	$FF

	w	=	i_w	*	Lumen
	h	=	i_h	*	Lumen
	If	w	<=	0	Or	h	<=	0	:	ProcedureReturn	#Null	:	EndIf

	If	RS_Prefs\IsAlias
		iFlags	=	#PB_Image_TransparentBlack
	Else
		iFlags	=	#PB_Image_Transparent
	EndIf

	Image	=	CreateImage(#PB_Any, i_w * 2, i_h * 2, 32, iFlags)
	If	IsImage(Image)	=	0	:	ProcedureReturn	#Null	:	EndIf

	StartDrawing(ImageOutput(Image))
	DrawingMode(#PB_2DDrawing_AlphaChannel)
	DrawAlphaImage(ImageID(ID), (OutputWidth() - i_w) / 2	+ XOffset, (OutputHeight() - i_h) / 2 + YOffset, Alpha)
	StopDrawing()
	ResizeImage(Image, w, h, #PB_Image_Smooth)

	w	=	i_w	*	2
	h	=	i_h	*	2
	ResizeImage(Image, w, h, #PB_Image_Smooth)

	StartDrawing(ImageOutput(Image))
	DrawingMode(#PB_2DDrawing_CustomFilter)
	CustomFilterCallback(@Blt_Shaddow())
	Box(0, 0, w, h)
	DrawingMode(#PB_2DDrawing_AlphaBlend)
	DrawAlphaImage(ImageID(ID), (OutputWidth() - i_w) / 2, (OutputHeight() - i_h) / 2)
	StopDrawing()

	Image_Cut(Image, 0, 0)
	Image_Clone(Image, ID)

	FreeImage(Image)

	ProcedureReturn	#True

EndProcedure
Procedure	Image_Border(ID, Color.l, Size=1)

	; draw frameborder around image

	If	IsImage(ID)	=	#Null	Or	Size	<=	0 :	ProcedureReturn	#False	:	EndIf

	Protected	w, h, i_w, i_h, x, iFlags, Image

	i_w	=	ImageWidth(ID)
	i_h	=	ImageHeight(ID)

	If	RS_Prefs\IsAlias
		iFlags	=	#PB_Image_TransparentBlack
	Else
		iFlags	=	#PB_Image_Transparent
	EndIf

	Image	=	CreateImage(#PB_Any, i_w + Size * 2, i_h + Size * 2, 32, iFlags)
	If	IsImage(Image)	=	0	:	ProcedureReturn	#False	:	EndIf

	StartDrawing(ImageOutput(Image))
	DrawingMode(#PB_2DDrawing_AlphaBlend)
	For	x	=	0	To	Size * 2
		DrawImage(ImageID(ID), x, 0);, OutputWidth(), OutputHeight())
		DrawImage(ImageID(ID), 0, x);, OutputWidth(), OutputHeight())
		DrawImage(ImageID(ID), x, x);, OutputWidth(), OutputHeight())
		;DrawImage(ImageID(ID), OutputWidth() - (i_w + x), Size)
	Next
	DrawingMode(#PB_2DDrawing_CustomFilter)
	CustomFilterCallback(@Blt_Frame())
	Box(0, 0, OutputWidth(), OutputHeight(), $FF000000|Color)
	DrawingMode(#PB_2DDrawing_AlphaBlend)
	DrawAlphaImage(ImageID(ID), Size, Size)
	StopDrawing()

	Image_Clone(Image, ID)
	FreeImage(Image)

	ProcedureReturn	#True

EndProcedure
Procedure	Image_Update(x=0, y=0)	; Clear, Colorize, Pale, False...

	Protected	i, n, w, h

	RS_Image\State	=	0

	I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1

	CopyImage(#I_MAIN, #I_TEMP)

	I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1

	With	RS_Image

		If	IsWindow(#W_IMAGE)
			\x	=	WindowX(#W_IMAGE)
			\y	=	WindowY(#W_IMAGE)
		EndIf

		If	\DefAlpha	>	100
			\DefAlpha	=	100
		ElseIf	\DefAlpha	<	0
			\DefAlpha	=	0
		EndIf

		If	Abs(\DefAngle)	>=	360.0
			\DefAngle	=	0
		EndIf

		If	\DefZoomX	<=	0
			\DefZoomX	=	1.0
		EndIf
		If	\DefZoomY	<=	0
			\DefZoomY	=	1.0
		EndIf

		If	\IsCut
			Image_Cut(#I_TEMP, $FF000000|\DefCutRGB, \DefCutMode)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		w	=	ImageWidth(#I_TEMP)
		h	=	ImageHeight(#I_TEMP)

		If	\IsCrop
			StartDrawing(ImageOutput(#I_TEMP))
			DrawingMode(#PB_2DDrawing_AllChannels)
			FrontColor($FFFF00FF)
			If	\IsCropL	:	Box(0, 0, w * (\DefCropL * 0.01), h)		:	EndIf
			If	\IsCropR	:	Box(w - w * (\DefCropR * 0.01), 0, w, h)	:	EndIf
			If	\IsCropT	:	Box(0, 0, w, h * (\DefCropT * 0.01))		:	EndIf
			If	\IsCropB	:	Box(0, h - h * (\DefCropB * 0.01), w, h)	:	EndIf
			StopDrawing()
			Image_Cut(#I_TEMP, $FFFF00FF)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsForm
			Image_Form(#I_TEMP, \DefFormMode)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsFalse
			Image_False(#I_TEMP, \DefFalseMode)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		StartDrawing(ImageOutput(#I_TEMP))

		w	=	OutputWidth()
		h	=	OutputHeight()

		If	\IsPale
			n	=	255 - 2.55 * \DefPale	; alpha
			DrawingMode(#PB_2DDrawing_CustomFilter)
			CustomFilterCallback(@Blt_Grey())
			Box(0, 0, w, h, \DefPaleMode)
			DrawingMode(#PB_2DDrawing_AlphaClip)
			If	\IsCrop
				DrawAlphaImage(ImageID(#I_MAIN), -ImageWidth(#I_MAIN) * (\DefCropL * 0.01), -ImageHeight(#I_MAIN) * (\DefCropT * 0.01), n)
			Else
				DrawAlphaImage(ImageID(#I_MAIN), 0, 0, n)
			EndIf
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsShine
			DrawingMode(#PB_2DDrawing_CustomFilter)
			CustomFilterCallback(@Blt_Shine())
			Box(0, 0, w, h, \DefShine)	; <- \DefShineMode
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsInvert
			DrawingMode(#PB_2DDrawing_CustomFilter)
			CustomFilterCallback(@Blt_Invert())
			Box(0, 0, w, h, \DefInvertMode)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsGrey
			DrawingMode(#PB_2DDrawing_CustomFilter)
			CustomFilterCallback(@Blt_Grey())
			Box(0, 0, w, h, \DefGreyMode)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsColor
			DrawingMode(#PB_2DDrawing_CustomFilter)
			CustomFilterCallback(@Blt_Color())
			Box(0, 0, w, h, \DefColorRGB)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsContrast
			DrawingMode(#PB_2DDrawing_CustomFilter)
			CustomFilterCallback(@Blt_Contrast())
			Box(0, 0, w, h, \DefContrast)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsSwap
			DrawingMode(#PB_2DDrawing_CustomFilter)
			CustomFilterCallback(@Blt_Swap())
			Box(0, 0, w, h, \DefSwapMode)	; 0/1/2
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	RS_Prefs\IsAlpha
			DrawingMode(#PB_2DDrawing_CustomFilter)
			CustomFilterCallback(@Blt_NoAlpha())
			Box(0, 0, w, h)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsFilter
			DrawingMode(#PB_2DDrawing_CustomFilter)
			CustomFilterCallback(@Blt_Filter())
			Box(0, 0, w, h, \DefFilterMode)	; Pen = 0=red/1=green/2=blue
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		StopDrawing()

		; Encode Bit-shifted
		If	\IsShift
			n	=	Image_Shift(#I_TEMP, \DefShiftMask)
			If	n
				For	i	=	0	To	CountGadgetItems(#G_ImageInfo)	-	1
					If	Left(GetGadgetItemText(#G_ImageInfo, i), 6)	=	"Depth:"
						AddGadgetItem(#G_ImageInfo, i + 1, "Shifted:  " + FormatNumber(n,0) + " colors")
						Break
					EndIf
				Next
			EndIf
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsClear	; Transparent color?
			Image_Clear(#I_TEMP, \DefClearRGB, \DefClearRange)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsEncode
			If	\DefEncodeMode	>=	4	; Brute?
				n	=	Image_Brute(#I_TEMP, \IsFloyd)
			Else
				n	=	Image_Encode(#I_TEMP, 1 << \DefEncodeMode, \IsFloyd)
			EndIf
			If	n
				For	i	=	0	To	CountGadgetItems(#G_ImageInfo)	-	1
					If	Left(GetGadgetItemText(#G_ImageInfo, i), 6)	=	"Depth:"
						AddGadgetItem(#G_ImageInfo, i + 1, "Encoded:  " + Str(n) + " colors")
						Break
					EndIf
				Next
			EndIf
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsGhost
			Image_Ghost(#I_TEMP, \DefGhost, \IsGhostC, \IsGhostL, \IsGhostR, \IsGhostT, \IsGhostB)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\DefZoomX	+	\DefZoomY	>	2.0
			Image_Rotate(#I_TEMP,\DefAngle, 2)
			Image_Cut(#I_TEMP)
			Image_Zoom(#I_TEMP,	\DefZoomX, \DefZoomY, RS_Prefs\IsRaw)
		Else
			Image_Zoom(#I_TEMP,	\DefZoomX, \DefZoomY, RS_Prefs\IsRaw)
			Image_Rotate(#I_TEMP,\DefAngle, 2)
			Image_Cut(#I_TEMP)
		EndIf
		If	IsWindow(#W_IMAGE)	; Desktop-Position
			RS_Image\x	=	WindowX(#W_IMAGE) + (WindowWidth(#W_IMAGE)	- ImageWidth(#I_TEMP))	/ 2
			RS_Image\y	=	WindowY(#W_IMAGE) + (WindowHeight(#W_IMAGE)	- ImageHeight(#I_TEMP))	/ 2
		EndIf
		I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1

		If	\IsBorder
			Image_Border(#I_TEMP, \DefBorderRGB, \DefBorder)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		If	\IsShadow
			Image_Shaddow(#I_TEMP, \DefShadowX, \DefShadowY, \DefShadowLumen, \DefShadow)
			I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1
		EndIf

		Image_Show(#I_TEMP, 2.55 * \DefAlpha, x, y)
		I_STATE(Str(RS_Image\State) + "%")	:	RS_Image\State	+	1

		SetMenuItemState(#MNU_SHOW, #M_Gray, \IsGrey)

	EndWith

EndProcedure

Procedure	Image_Init(File$, x=0, y=0)

	Protected	RetVal, iEvent, iMenu, iKey, iClear, i, t$, xa, ya, wz.f, hz.f, *Image, iFlags

	Protected	Time.q	=	ElapsedMilliseconds(), IsTimeClose

	DisableMenuItem(#MNU_SHOW, #M_Top,	0)

	XorCrypt::SetPassword(GetGadgetText(#G_Password))

	RS_Prefs\IsAlias	=	Bool(GetGadgetItemState(#G_PrefsList, #PL_ALIAS)	&	#PB_ListIcon_Checked)	; Dark alias-alpha?

	; **********************************************************************
	;{ Load image from file / clipboard or Error! }
	With	RS_Image
		If	\IsClipboard	; from clipboard?

			If	IsClipboardFormatAvailable_(#CF_BITMAP)
				If	GetClipboardImage(#I_MAIN, 32)
					DisableMenuItem(#MNU_SHOW, #M_Top, 1)
				EndIf
			EndIf

		ElseIf	File_Load(File$)	; Decrypt / Unpack (recursive)

			If	IFF::Check(\FileMemory)
				IFF::Catch(#I_MAIN, \FileMemory, \FileLength);, 1, \IsRaw)
			ElseIf	CatchImage(#I_MAIN, \FileMemory)	=	0
				GDIP::Catch(#I_MAIN, \FileMemory, \FileLength, RS_Prefs\IsAlias)
			EndIf
			If	\FileMemory\l	=	#ID_GIF	; *** AnimGIF?
				While	RS_Info\Frames		<	ImageFrameCount(#I_MAIN)	; count & playtime in ms
					SetImageFrame(#I_MAIN, RS_Info\Frames)	; ID
					If	\DefAnimDelay
						i	=	Tools::Max(0, GetImageFrameDelay(#I_MAIN) + \DefAnimDelay)	; ± Delay
						RS_Info\Time	+	i
						SetImageFrameDelay(#I_MAIN, i)
					Else
						RS_Info\Time	+	GetImageFrameDelay(#I_MAIN)
					EndIf
					RS_Info\Frames	+	1
				Wend
				SetImageFrame(#I_MAIN, 0)
			EndIf

		EndIf
	EndWith
	;}
	; **********************************************************************

	; ----------------------------------------------------------------------
	;{ Icon or no AlphaChannel or Gif and no Anim (multiframes not resizable)
	If	IsImage(#I_MAIN)	And	(RS_Image\IsClipboard	=	0					And
	  	                	   	 RS_Image\FileMemory\l	=	#ID_ICO			Or
	  	                	   	 UCase(GetExtensionPart(File$)) = "ICO"	Or
	  	                	   	 ImageDepth(#I_MAIN) < 32)	;	Or	(\IsAnimFrame = 0 And ImageFrameCount(#I_MAIN) > 1)

		If	RS_Prefs\IsAlias
			iFlags	=	#PB_Image_TransparentBlack
		Else
			iFlags	=	#PB_Image_Transparent
		EndIf

		CopyImage(#I_MAIN, #I_TEMP)

		CreateImage(#I_MAIN, ImageWidth(#I_TEMP), ImageHeight(#I_TEMP), 32, iFlags)

		StartDrawing(ImageOutput(#I_MAIN))
		DrawingMode(#PB_2DDrawing_AllChannels)
		DrawImage(ImageID(#I_TEMP), 0, 0)
		StopDrawing()

	EndIf
	;}
	; ----------------------------------------------------------------------

	; ----------------------------------------------------------------------
	;{ ********** Info ? ********** }
	With	RS_Info
		If	\IsInfo	=	#False	And	IsImage(#I_MAIN)

			\IsInfo	=	#True	; check in main to not calc every time

			ClearGadgetItems(#G_ImageInfo)

			If	RS_Image\IsClipboard
				\File$	=	"Clipboard"
				\Size		=	0
			Else
				\File$	=	GetFilePart(File$)
				\Size		=	RS_Image\FileLength
			EndIf

			\Width	=	ImageWidth(#I_MAIN)
			\Height	=	ImageHeight(#I_MAIN)

			\Colors	=	Image_Colors(#I_MAIN)
			\Depth	=	Image_Depth(\Colors)

			AddGadgetItem(#G_ImageInfo, -1, \File$)

			If	\Frames	>	1
				\Header$	=	PeekS(RS_Image\FileMemory, 6, #PB_Ascii)
				\Delay	=	\Time	/	\Frames
				AddGadgetItem(#G_ImageInfo, -1, "Header:   "	+	\Header$)
				AddGadgetItem(#G_ImageInfo, -1, "Frames:   "	+	Str(\Frames))
				AddGadgetItem(#G_ImageInfo, -1, "Time:     "	+	Tools::StrTime(\Time, 1))
				AddGadgetItem(#G_ImageInfo, -1, "Delay:    Ø "+	Str(\Delay) + " ms")
			EndIf

			AddGadgetItem(#G_ImageInfo, -1, "Width:    "	+	FormatNumber(\Width, 0))
			AddGadgetItem(#G_ImageInfo, -1, "Height:   "	+	FormatNumber(\Height,0))
			AddGadgetItem(#G_ImageInfo, -1, "Colors:   "	+	FormatNumber(\Colors,0))
			AddGadgetItem(#G_ImageInfo, -1, "Depth:    "	+	Str(\Depth))

			If	\Size
				AddGadgetItem(#G_ImageInfo, -1, "Size:     "	+	Tools::StrSize(\Size))
				AddGadgetItem(#G_ImageInfo, -1, FormatDate("Created:  %dd-%mm-%yyyy %hh:%ii:%ss", GetFileDate(File$, #PB_Date_Created)))
				AddGadgetItem(#G_ImageInfo, -1, FormatDate("Accessed: %dd-%mm-%yyyy %hh:%ii:%ss", GetFileDate(File$, #PB_Date_Accessed)))
				AddGadgetItem(#G_ImageInfo, -1, FormatDate("Modified: %dd-%mm-%yyyy %hh:%ii:%ss", GetFileDate(File$, #PB_Date_Modified)))
			EndIf

			SetGadgetState(#G_ImageInfo, 0)

		EndIf
	EndWith
	;}
	; ----------------------------------------------------------------------

	File_Free()

	; ----------------------------------------------------------------------
	;{ Error? }
	If	IsImage(#I_MAIN)	<=	#Null
		ClearGadgetItems(#G_ImageInfo)
		AddGadgetItem(#G_ImageInfo, -1, "Error")
		If	RS_Image\IsClipboard
			t$	=	"No Bitmap format found in the clipboard."
			AddGadgetItem(#G_ImageInfo, -1, t$)
		Else
			t$	=	"Cannot load as image!"
			AddGadgetItem(#G_ImageInfo, -1, t$)
			t$	=	t$	+	"||"	+	File$
		EndIf
		SetGadgetState(#G_ImageInfo, 0)
		I_STATE("ERROR")
		Tools::InfoRequest("Error", t$)
		ProcedureReturn	#Null
	EndIf
	;}
	; ----------------------------------------------------------------------

	Gadget_AddFile(#G_FILE, File$)

	RS_Image\RealWidth	=	ImageWidth(#I_MAIN)
	RS_Image\RealHeight	=	ImageHeight(#I_MAIN)

	RS_Prefs\IsLimit		=	Bool(GetGadgetItemState(#G_PrefsList, #PL_LIMIT)	&	#PB_ListIcon_Checked)	; Limit size?

	RS_Prefs\IsAlias		=	Bool(GetGadgetItemState(#G_PrefsList, #PL_ALIAS)	&	#PB_ListIcon_Checked)	; Dark alias-alpha?
	RS_Prefs\IsAlpha		=	Bool(GetGadgetItemState(#G_PrefsList, #PL_ALPHA)	&	#PB_ListIcon_Checked)	; Remove alpha?
	RS_Prefs\IsShadow		=	Bool(GetGadgetItemState(#G_PrefsList, #PL_SHADOW)	&	#PB_ListIcon_Checked)	; Prereserve shadow?

	RS_Prefs\IsClose		=	Bool(GetGadgetItemState(#G_PrefsList, #PL_CLOSE)	&	#PB_ListIcon_Checked)	; Autoclose	in 600 sec?
	RS_PW\IsPWFreeAuto	=	Bool(GetGadgetState(#G_IsPWFreeAuto)	&	#PB_Checkbox_Checked)	; Free PW when autoclose?

	If	RS_Prefs\IsClose	:	RS_Prefs\IsClose	=	ElapsedMilliseconds()	+	#T_CLOSE	*	1000	:	EndIf

	; **********************************************************************
	;{ AnimFrames (GIF)? -> Call Image_Anim() or show #Frame }
	If	RS_Image\IsAnimFrame	=	#PB_Checkbox_Unchecked	And	ImageFrameCount(#I_MAIN)	>	1
		RetVal	=	Anim_Show(File$, x, y, Time)
		ProcedureReturn	RetVal
	EndIf

	If	ImageFrameCount(#I_MAIN)	>	1
		i	=	Tools::Min(RS_Image\DefAnimFrame, ImageFrameCount(#I_MAIN))
		i	=	Tools::Max(0, i - 1)
		RS_Image\DefAnimFrame	=	i
		SetGadgetState(#G_DefAnimFrame, i + 1)
		SetImageFrame(#I_MAIN, RS_Image\DefAnimFrame)	; set #anim-frame
	EndIf
	;}
	; **********************************************************************

	SetMenuItemState(#MNU_SHOW, #M_Time, RS_Prefs\IsClose)	; Time limit

	Image_Flip(#I_MAIN, RS_Image\DefFlipMode)	; must seperate
	Image_Update(x,y)

	wz	=	3.0	/	ImageWidth(#I_MAIN)
	hz	=	3.0	/	ImageHeight(#I_MAIN)

	AddGadgetItem(#G_ImageInfo, -1, "Done:     "	+	Tools::StrTime(ElapsedMilliseconds() - Time, 1))
	Menu_TimerOff(#MNU_SHOW)

	I_STATE("OK")

	If	RS_Prefs\IsHide	:	HideWindow(#W_MAIN, 1)	:	EndIf

	; Blink?
	While	RS_Prefs\IsBlink
		HideWindow(#W_IMAGE, 1)	:	Delay(50)
		HideWindow(#W_IMAGE, 0)	:	Delay(50)
		RS_Prefs\IsBlink	-	1
	Wend

	With	RS_Image
		Repeat

			iEvent	=	WaitWindowEvent(100)	; must if image ist jp2 + transparency

			;*********************************************************************
			;{ Image Popupmenu & Menu Events }
			Select	iEvent

				Case	#PB_Event_RightClick

					If	GetMenuItemState(#MNU_SHOW, #M_Time)
						Menu_TimerOn(#MNU_SHOW)
					EndIf
					DisplayPopupMenu(#MNU_SHOW, WindowID(#W_IMAGE))

				Case	#PB_Event_Menu

					iMenu	=	EventMenu()
					iKey	=	-1

					Select	iMenu

						Case	#M_Quit		:	Break
						Case	#M_Time		:	iKey	=	#VK_T

						Case	#M_FlipH		:	iKey	=	#VK_H
						Case	#M_FlipV		:	iKey	=	#VK_V
						Case	#M_Reset		:	iKey	=	#VK_RETURN
						Case	#M_Copy		:	iKey	=	#VK_C
						Case	#M_Gray		:	iKey	=	#VK_G
						Case	#M_Clear		:	iKey	=	#VK_O
						Case	#M_Top		:	iKey	=	#VK_F	; add to toplist
						Case	#M_SavePNG	:	iKey	=	#VK_S

						Case	#M_Size0	; original size 100%
							\DefZoomX	=	1.00
							\DefZoomY	=	1.00
							Image_Update()
						Case	#M_SizeH1 To #M_SizeL6
							i	=	Val(GetMenuItemText(#MNU_SHOW, iMenu))
							\DefZoomX	+	0.01	*	i
							\DefZoomY	+	0.01	*	i
							Image_Update()

						Case	#M_Angle0	; original degree 0°
							\DefAngle	=	0
							Image_Update()
						Case	#M_AngleL1 To #M_AngleH6
							i	=	Val(GetMenuItemText(#MNU_SHOW, iMenu))
							\DefAngle	+	i
							Image_Update()

						Case	#M_Alpha0	; original alpha 255
							\DefAlpha	=	100
							Image_Update()
						Case	#M_AlphaL1 To #M_AlphaH3
							i	=	Val(GetMenuItemText(#MNU_SHOW, iMenu))
							\DefAlpha	+	i
							Image_Update()

					EndSelect

					iEvent	=	#WM_KEYDOWN

				Case #WM_SYSKEYDOWN	; resize image with alt & lmb

					xa	=	WindowMouseX(#W_IMAGE)
					ya	=	WindowMouseY(#W_IMAGE)

					If	xa	>	0	And	ya	>	0
						Repeat
							Select	WindowEvent()
								Case	#Null
									Delay(15)
								Case	#WM_LBUTTONUP, #WM_SYSKEYUP
									Break

								Default

									If	GetAsyncKeyState_(#VK_LBUTTON)	&	$8000

										x	=	WindowMouseX(#W_IMAGE)
										y	=	WindowMouseY(#W_IMAGE)

										If	(x	>	0	And	y	>	0)	And	(xa	<>	x	Or	ya	<>	y)

											\DefZoomX	+	(wz	*	(x - xa))
											\DefZoomY	+	(hz	*	(y - ya))

											xa	=	x
											ya	=	y

											Image_Update()

										EndIf
									EndIf

							EndSelect
						ForEver
					EndIf

					iKey		=	#Null
					iEvent	=	#Null

				Case #WM_LBUTTONDOWN

					If	iClear	; Set transparency?
						iClear	=	#False
						If	StartDrawing(ImageOutput(#I_TEMP))
							\DefClearRGB	=	Point(WindowMouseX(#W_IMAGE), WindowMouseY(#W_IMAGE))
							StopDrawing()
							If	\IsClear	; set color-data to canvas
								Gadget_SetColor(#G_DefClearRGB,	\DefClearRGB)
							Else
								SetGadgetData(#G_DefClearRGB,	\DefClearRGB)
							EndIf
							If	StartDrawing(ImageOutput(#I_MAIN))	; Occupacy
								DrawingMode(#PB_2DDrawing_CustomFilter)
								CustomFilterCallback(@Blt_Clear())
								Box(0, 0, OutputWidth(), OutputHeight(), $FF000000|\DefClearRGB)
								StopDrawing()
							EndIf
							Image_Update()
						EndIf
					Else
						SendMessage_(WindowID(#W_IMAGE), #WM_NCLBUTTONDOWN, #HTCAPTION, 0)
					EndIf

				Case	#WM_KEYDOWN
					iKey	=	EventwParam()

				Case	#WM_MOUSEWHEEL
					iEvent	=	#WM_KEYDOWN
					If MouseWheelDelta()	>	0
						\DefZoomX	+	0.02
						\DefZoomY	+	0.02
						iKey	=	#VK_OEM_PLUS	; down
					Else
						\DefZoomX	-	0.02
						\DefZoomY	-	0.02
						iKey	=	#VK_OEM_MINUS	; up
					EndIf

			EndSelect
			;}
			;*********************************************************************

			;*********************************************************************
			;{ Image Key Events & Move window & Q-Exit }
			Select	iEvent

				Case	#WM_KEYDOWN
					Select	iKey

						Case	#VK_H
							\DefFlipMode	!	#Flag_FlipX	:	Image_Flip(#I_MAIN, #Flag_FlipX)	:	Image_Update()
						Case	#VK_V
							\DefFlipMode	!	#Flag_FlipY	:	Image_Flip(#I_MAIN, #Flag_FlipY)	:	Image_Update()

						Case	#VK_OEM_PLUS
							\DefZoomX	+	0.01
							\DefZoomY	+	0.01
							Image_Update()
						Case	#VK_OEM_MINUS
							\DefZoomX	-	0.01
							\DefZoomY	-	0.01
							Image_Update()

						Case	#VK_DOWN
							\DefZoomY	+	0.05	:	Image_Update()
						Case	#VK_UP
							\DefZoomY	-	0.05	:	Image_Update()
						Case	#VK_RIGHT
							\DefZoomX	+	0.05	:	Image_Update()
						Case	#VK_LEFT
							\DefZoomX	-	0.05	:	Image_Update()

						Case	#VK_R
							\DefAngle	+	1.0	:	Image_Update()
						Case	#VK_L
							\DefAngle	-	1.0	:	Image_Update()

						Case	#VK_A
							\DefAlpha	+	2	:	Image_Update()	; %
						Case	#VK_B
							\DefAlpha	-	2	:	Image_Update()	; %

						Case	#VK_C	; Copy to clipboars
							HideWindow(#W_IMAGE, 1)
							SetClipboardImage(#I_TEMP)
							Clip_Add(#I_TEMP)
							RS_Clip()\x	=	WindowX(#W_IMAGE)
							RS_Clip()\y	=	WindowY(#W_IMAGE)
							Delay(100)
							HideWindow(#W_IMAGE, 0)

						Case	#VK_G
							\IsGrey!1	:	Image_Update(#W_IMAGE)
						Case	#VK_O	; Transparent color
							If	Tools::InfoRequest("Color", "Set transparency of image?" + #LF$ + "Click with left mousebutton on pixelcolor.", "OK;Cancel")	=	0
								iClear	=	#True	; set transparency with next lmb
							EndIf

						Case	#VK_F	; Top-Favorites
							If	Top_Add(File$)
								\TopID	=	#Null	:	Top_Update()
								Tools::InfoRequest("Favorites", "Image added to favorites!")
							Else	; already added!
								Tools::InfoRequest("Favorites", "Image with presets already exists!")
							EndIf

						Case	#VK_S	; SavePNG
							Image_Save(#I_TEMP)

						Case	#VK_RETURN	; Reset
							RetVal	=	#True
							Break

						Case	#VK_T	; Timelimit
							If	RS_Prefs\IsClose
								IsTimeClose			=	RS_Prefs\IsClose
								RS_Prefs\IsClose	=	0
								Menu_TimerOff(#MNU_SHOW)
							ElseIf	IsTimeClose
								RS_Prefs\IsClose	=	IsTimeClose
							Else
								RS_Prefs\IsClose	=	ElapsedMilliseconds()	+	#T_CLOSE	*	1000
							EndIf
							SetMenuItemState(#MNU_SHOW, #M_Time, RS_Prefs\IsClose)

						Case	#K_EXIT
							Break

					EndSelect

				Default

					If	GetAsyncKeyState_(#K_EXIT)	&	$8000
						Break
					ElseIf	RS_Prefs\IsESC	And	GetAsyncKeyState_(#VK_ESCAPE)	&	$8000
						Break

					ElseIf	RS_Prefs\IsClose	And	ElapsedMilliseconds()	>	RS_Prefs\IsClose	; timeclose
						If	RS_PW\IsPWFreeAuto
							XorCrypt::SetPassword(#Null$)
							SetGadgetText(#G_Password, #Null$)
						EndIf

						Break

					EndIf

			EndSelect
			;}
			;*********************************************************************

		Until iEvent = #PB_Event_CloseWindow
	EndWith

	RS_Image\x	=	WindowX(#W_IMAGE)
	RS_Image\y	=	WindowY(#W_IMAGE)

	FreeImage(#I_TEMP)
	FreeImage(#I_MAIN)
	CloseWindow(#W_IMAGE)

	ProcedureReturn	RetVal

EndProcedure

Procedure	Frame_DrawRaster()

	; Raster-Clear for transparency

	Protected	x, y, i

	Protected	w	=	OutputWidth()
	Protected	h	=	OutputHeight()

	Box(0, 0, w, h, #White)

	w	/	(#S_RAS << 1)
	h	/	#S_RAS

	FrontColor($D4D4D4)

	For	y	=	0	To	h

		For	x	=	0	To	w
			Box((x * #S_RAS << 1) + i * #S_RAS, y * #S_RAS, #S_RAS, #S_RAS)
		Next

		i!1

	Next

EndProcedure
Procedure	Frame_Clear(Mode=1)

	If	Mode	And	IsImage(#I_ANIM)
		FreeImage(#I_ANIM)
	EndIf

	ResizeGadget(#G_FrameImage, 0, 0, GadgetWidth(#G_FrameAera),GadgetHeight(#G_FrameAera))
	SetGadgetAttribute(#G_FrameAera, #PB_ScrollArea_InnerWidth,	GadgetWidth(#G_FrameAera)-2)
	SetGadgetAttribute(#G_FrameAera, #PB_ScrollArea_InnerHeight,GadgetHeight(#G_FrameAera)-2)

	StartDrawing(CanvasOutput(#G_FrameImage))
	Frame_DrawRaster()
	StopDrawing()

	SetGadgetState(#G_FrameID, 1)

	DisableGadget(#G_FrameCopy, 1)
	DisableGadget(#G_FrameSave, 1)
	DisableGadget(#G_FrameClear,1)

	If	IsImage(#I_SHEET)
		FreeImage(#I_SHEET)
	EndIf

EndProcedure
Procedure	Frame_Show(File$, FrameID)

	Static	OldFile$

	Protected	ID, iw.f, ih.f, ow.f, oh.f
	Protected	z.f, zw.f, zh.f

	SetGadgetState(#G_FramePreview, 0)
	XorCrypt::SetPassword(GetGadgetText(#G_Password))	; important!

	If	OldFile$	<>	File$
		OldFile$	=	#Null$
		If	IsImage(#I_ANIM)
			FreeImage(#I_ANIM)
		EndIf
	EndIf

	If	IsImage(#I_ANIM)	=	#Null	And	File_Load(File$)	>	0

		With	RS_Image
			If	IFF::Check(\FileMemory)
				IFF::Catch(#I_ANIM, \FileMemory, \FileLength);, 1, \IsRaw)
			ElseIf	CatchImage(#I_ANIM, \FileMemory)	=	0
				GDIP::Catch(#I_ANIM, \FileMemory, \FileLength, RS_Prefs\IsAlias)
			EndIf
		EndWith

		File_Free()

		Gadget_AddFile(#G_FILE, File$)

	EndIf

	; Free AnimSheet / AnimFrame (Save/Copy)
	If	IsImage(#I_SHEET)
		FreeImage(#I_SHEET)
	EndIf

	If	IsImage(#I_ANIM)	=	#Null
		ProcedureReturn
	EndIf

	OldFile$	=	File$

	If	ImageFrameCount(#I_ANIM)	>	1
		If	FrameID	<	0
			FrameID	=	0
		ElseIf	FrameID	>=	ImageFrameCount(#I_ANIM)
			FrameID	=	ImageFrameCount(#I_ANIM)	-	1
		EndIf
		SetImageFrame(#I_ANIM, FrameID)
	Else
		FrameID	=	0
	EndIf

	Frame_Clear(0)

	DisableGadget(#G_FrameCopy, Bool(IsImage(#I_ANIM)=0))
	DisableGadget(#G_FrameSave, Bool(IsImage(#I_ANIM)=0))
	DisableGadget(#G_FrameClear,Bool(IsImage(#I_ANIM)=0))

	iw	=	ImageWidth(#I_ANIM)
	ih	=	ImageHeight(#I_ANIM)

	; *** Draw frame by aspect ratio of output ***
	StartDrawing(CanvasOutput(#G_FrameImage))

	; Raster-Clear for transparency
	Frame_DrawRaster()

	ow	=	OutputWidth()
	oh	=	OutputHeight()

	If	ow	<	iw	Or	oh	<	ih
		zw	=	ow	/ iw
		zh	=	oh	/ ih
		If	zw	<	zh
			z	=	zw
		Else
			z	=	zh
		EndIf
		zw	=	z	*	iw
		zh	=	z	*	ih
	Else
		z	=	1.0
		zw	=	iw
		zh	=	ih
	EndIf

	DrawingMode(#PB_2DDrawing_AlphaBlend)
	DrawImage(ImageID(#I_ANIM), (ow - zw) * 0.5, (oh - zh) * 0.5, zw, zh)

	StopDrawing()

	CopyImage(#I_ANIM, #I_SHEET)

	ClearGadgetItems(#G_ImageInfo)
	AddGadgetItem(#G_ImageInfo, -1, GetFilePart(File$))
	AddGadgetItem(#G_ImageInfo, -1, "Frames:  "	+	Str(ImageFrameCount(#I_ANIM)))
	AddGadgetItem(#G_ImageInfo, -1, "Width:   "	+	FormatNumber(ImageWidth(#I_ANIM), 0))
	AddGadgetItem(#G_ImageInfo, -1, "Height:  "	+	FormatNumber(ImageHeight(#I_ANIM),0))
	AddGadgetItem(#G_ImageInfo, -1, "Preview: "	+	FormatNumber(zw, 0) + " × " + FormatNumber(zh, 0))
	AddGadgetItem(#G_ImageInfo, -1, "Factor:  "	+	RTrim(RTrim(StrF(z, 3), "0"),"."))
	SetGadgetState(#G_ImageInfo, 0)

	SetGadgetState(#G_FrameID, FrameID+1)

EndProcedure
Procedure	Frame_Preview(File$)

	Static	OldFile$

	Protected	ID, i, x, y, cx, cy, t$, iFlags
	Protected	FrameN, FrameW, FrameH

	SetGadgetState(#G_FrameShow, 0)
	XorCrypt::SetPassword(GetGadgetText(#G_Password))	; important!

	If	OldFile$	<>	File$
		OldFile$	=	#Null$
		If	IsImage(#I_ANIM)
			FreeImage(#I_ANIM)
		EndIf
	EndIf

	If	IsImage(#I_ANIM)	=	#Null	And	File_Load(File$)	>	0

		With	RS_Image
			If	IFF::Check(\FileMemory)
				IFF::Catch(#I_ANIM, \FileMemory, \FileLength);, 1, \IsRaw)
			ElseIf	CatchImage(#I_ANIM, \FileMemory)	=	0
				GDIP::Catch(#I_ANIM, \FileMemory, \FileLength, RS_Prefs\IsAlias)
			EndIf
		EndWith

		File_Free()

		Gadget_AddFile(#G_FILE, File$)

	EndIf

	DisableGadget(#G_FrameClear,Bool(IsImage(#I_ANIM)=0))

	; Free AnimSheet / AnimFrame (Save/Copy)
	If	IsImage(#I_SHEET)
		FreeImage(#I_SHEET)
	EndIf

	If	IsImage(#I_ANIM)	=	#Null
		Tools::InfoRequest("Error", "Cannot load as anim-image!||" + File$)
		ProcedureReturn
	EndIf

	OldFile$	=	File$

	RS_Image\DefFrameX		=	GetGadgetState(#G_FrameX)
	RS_Image\IsFrameBorder	=	GetGadgetState(#G_FrameBorder)
	RS_Image\IsFrameNumber	=	GetGadgetState(#G_FrameNumber)

	FrameW	=	ImageWidth(#I_ANIM)
	FrameH	=	ImageHeight(#I_ANIM)

	t$	=	GetMenuItemText(#MNU_SIZE, RS_Image\DefMenuID)
	RS_Image\DefMenuSize	=	ValF(StringField(t$, 2, Left(t$, 1)))	; "x"
	If	RS_Image\DefMenuSize	<=	0	:	RS_Image\DefMenuSize	=	1.0	:	EndIf

	FrameN	=	ImageFrameCount(#I_ANIM)
	FrameW	*	RS_Image\DefMenuSize
	FrameH	*	RS_Image\DefMenuSize

	; Canvassize
	If	FrameN	>=	RS_Image\DefFrameX
		cx	=	FrameW	*	RS_Image\DefFrameX
		cy	=	Round((FrameN	/	RS_Image\DefFrameX), #PB_Round_Up)	*	FrameH
	Else
		cx	=	FrameW	*	FrameN
		cy	=	FrameH
	EndIf
	If	GadgetWidth(#G_FrameImage)	<>	cx	Or	GadgetHeight(#G_FrameImage)	<>	cy
		ResizeGadget(#G_FrameImage, 0, 0, cx, cy)
		SetGadgetAttribute(#G_FrameAera, #PB_ScrollArea_InnerWidth, cx)
		SetGadgetAttribute(#G_FrameAera, #PB_ScrollArea_InnerHeight,cy)
	EndIf

	; Frame-Drawing *************************
	StartDrawing(CanvasOutput(#G_FrameImage))
	Frame_DrawRaster()
	cx	=	0
	cy	=	0
	DrawingFont(FontID(#FNT_INFO))
	For	i	=	0	To	(FrameN-1)

		DrawingMode(#PB_2DDrawing_AlphaBlend)
		SetImageFrame(#I_ANIM, i)
		DrawImage(ImageID(#I_ANIM), cx, cy, FrameW, FrameH)

		If	RS_Image\IsFrameBorder
			DrawingMode(#PB_2DDrawing_Outlined|#PB_2DDrawing_XOr)
			Box(cx, cy, FrameW, FrameH, #White)
		EndIf
		If	RS_Image\IsFrameNumber
			t$	=	Str(i+1)
			DrawingMode(#PB_2DDrawing_Default)
			DrawText(cx + FrameW - TextWidth(t$), cy + FrameH - TextHeight(t$), t$, #White, #Black)
		EndIf
		cx	+	FrameW
		If	cx	>=	OutputWidth()
			cx	=	0
			cy	+	FrameH
		EndIf
	Next

	StopDrawing()

	; Sheet-Drawing *************************

	If	RS_Prefs\IsAlias
		iFlags	=	#PB_Image_TransparentBlack
	Else
		iFlags	=	#PB_Image_Transparent
	EndIf

	CreateImage(#I_SHEET, GadgetWidth(#G_FrameImage), GadgetHeight(#G_FrameImage), 32, iFlags)
	StartDrawing(ImageOutput(#I_SHEET))
	y	=	1
	cx	=	0
	cy	=	0
	For	i	=	0	To	(FrameN-1)
		DrawingMode(#PB_2DDrawing_AlphaBlend)
		SetImageFrame(#I_ANIM, i)
		DrawImage(ImageID(#I_ANIM), cx, cy, FrameW, FrameH)
		cx	+	FrameW
		If	cx	>=	OutputWidth()	And	i	<	(FrameN-1)
			y	+	1
			cx	=	0
			cy	+	FrameH
		EndIf
	Next
	StopDrawing()

	ClearGadgetItems(#G_ImageInfo)
	AddGadgetItem(#G_ImageInfo, -1, GetFilePart(File$))
	AddGadgetItem(#G_ImageInfo, -1, "Frames:  "	+	Str(FrameN) + " (√" + StrF(Sqr(FrameN),2) + ")")
	AddGadgetItem(#G_ImageInfo, -1, "Width:   "	+	FormatNumber(ImageWidth(#I_ANIM),	0))
	AddGadgetItem(#G_ImageInfo, -1, "Height:  "	+	FormatNumber(ImageHeight(#I_ANIM),	0))
	AddGadgetItem(#G_ImageInfo, -1, "Preview: "	+	FormatNumber(ImageWidth(#I_SHEET),	0) + " × " + FormatNumber(ImageHeight(#I_SHEET), 0))
	AddGadgetItem(#G_ImageInfo, -1, "Sheet:   "	+	Str(RS_Image\DefFrameX) + " × " + Str(y))
	SetGadgetState(#G_ImageInfo, 0)

EndProcedure

Procedure	Clip_Encrypt()

	; Encrypt clipboard-image with password

	Protected	t$, iSize.q, *Mem_Ptr, Mem_Len
	Static	File$, Pattern

	XorCrypt::SetPassword(GetGadgetText(#G_Password))

	If	XorCrypt::GetPassword()	=	""
		Tools::InfoRequest("Encrypt", "Please enter a password.")
		ProcedureReturn
	EndIf

	File_Free()	; free all

	t$	=	SaveFileRequester("Save as encrypted clipboard-image", File$, "Encrypted|*.xor|All files|*.*", Pattern)	:	Pattern	=	SelectedFilePattern()
	If	t$	=	""	:	ProcedureReturn	:	EndIf

	If	UCase(Right(t$, 4))	<>	".XOR"
		t$	 + ".xor"
	EndIf

	File$	=	t$

	GetClipboardImage(#I_TEMP, 32)
	If	IsImage(#I_TEMP)	=	0	:	ProcedureReturn	:	EndIf

	If	GetGadgetState(#G_IsPWSaveJPG)	=	#PB_Checkbox_Checked
		RS_Image\FileMemory	=	EncodeImage(#I_TEMP, #PB_ImagePlugin_JPEG)
	Else
		RS_Image\FileMemory	=	EncodeImage(#I_TEMP, #PB_ImagePlugin_PNG);, 0, 8);, 0, 32)
	EndIf

	FreeImage(#I_TEMP)

	If	RS_Image\FileMemory
		RS_Image\FileLength	=	MemorySize(RS_Image\FileMemory)
		If	XorCrypt::LoadMemory(RS_Image\FileMemory, RS_Image\FileLength)	>	#Null
			iSize	=	XorCrypt::SaveMemory(File$, RS_Image\FileMemory, RS_Image\FileLength, 1)
		EndIf
	EndIf

	File_Free()

	If	iSize	>	0
		Tools::InfoRequest("Encrypted",
		       "The clipboard-image has been successfully encrypted.||"	+
		       "Filename: "	+	File$ +
		       "|Filesize: "	+	Tools::StrSize(iSize))
	Else
		Tools::InfoRequest("Error", File$ + "||The clipboard-image could not be encrypted.")
	EndIf

EndProcedure
Procedure	Clip_Add(ID)

	If	IsImage(ID)	=	0	:	ProcedureReturn	:	EndIf

	Protected	iw.f, ih.f
	Protected	z.f, zw.f, zh.f

	With	RS_Clip()

		If	ListSize(RS_Clip())	>	8
			LastElement(RS_Clip())
			If	IsImage(\ID)			:	FreeImage(\ID)				:	EndIf
			If	IsImage(\Icon)	:	FreeImage(\Icon)	:	EndIf
			DeleteElement(RS_Clip())
		EndIf

		FirstElement(RS_Clip())

		InsertElement(RS_Clip())
		\ID	=	Image_Clone(ID, #PB_Any)
		\Icon	=	Image_Clone(ID, #PB_Any)

		iw	=	ImageWidth(ID)
		ih	=	ImageHeight(ID)

		If	#S_CLIP	<	iw	Or	#S_CLIP	<	ih
			zw	=	#S_CLIP	/ iw
			zh	=	#S_CLIP	/ ih
			If	zw	<	zh
				z	=	zw
			Else
				z	=	zh
			EndIf
			zw	=	z	*	iw
			zh	=	z	*	ih
			ResizeImage(\Icon, zw, zh - 1)
		EndIf

	EndWith

	DisableGadget(#G_PASTE, 0)

EndProcedure
Procedure	Clip_List()

	Protected	iW, iEvent, ID

	If	ListSize(RS_Clip())	<=	0	:	ProcedureReturn	:	EndIf

	iW	=	OpenWindow(#PB_Any,
	  	 	           WindowX(#W_MAIN) + WindowMouseX(#W_MAIN) - #S_CLIP / 2,
	  	 	           WindowY(#W_MAIN) + WindowMouseY(#W_MAIN),
	  	 	           #S_CLIP,
	  	 	           ListSize(RS_Clip()) * #S_CLIP,
	  	 	           "Clip",
	  	 	           #PB_Window_NoGadgets|#PB_Window_BorderLess,
	  	 	           WindowID(#W_MAIN))

	With	RS_Clip()
		StartDrawing(WindowOutput(iW))
		DrawingMode(#PB_2DDrawing_AlphaBlend)
		ForEach	RS_Clip()
			DrawAlphaImage(ImageID(\Icon), (#S_CLIP - ImageWidth(\Icon)) / 2, ListIndex(RS_Clip()) * #S_CLIP + (#S_CLIP - ImageHeight(\Icon)) / 2)
		Next
		StopDrawing()
	EndWith

	Repeat

		iEvent	=	WaitWindowEvent()

		Select	iEvent
			Case	#PB_Event_LeftClick

				ID	=	Int(WindowMouseY(iW)	/	#S_CLIP)

				SelectElement(RS_Clip(), ID)
				MoveElement(RS_Clip(), #PB_List_First)

				SetClipboardImage(RS_Clip()\ID)

				ID	=	RS_Clip()\ID	; RetVal!
				RS_Image\x	=	RS_Clip()\x
				RS_Image\y	=	RS_Clip()\y

				Break

			Case	#PB_Event_RightClick,#PB_Event_CloseWindow,#WM_KEYDOWN

				Break

			Default

				If	GetActiveWindow()	<>	iW
					Break
				EndIf

; 				If	WindowMouseX(iW)	<	0	Or	WindowMouseY(iW)	<	0
; 					Break
; 				EndIf

		EndSelect

	ForEver

	While	WindowEvent()	:	Wend

	CloseWindow(iW)

	ProcedureReturn	ID

EndProcedure
;-
;- *** PREFERENCES ***
Procedure	PrefsInit(PrefsPath$, Mode)

	Protected	i, n, t$, p$, Password$

	If	Mode	=	#G_PrefsSave

		If	CreatePreferences(PrefsPath$, #PB_Preference_GroupSeparator)
			; ==========================
			;{ *** Save Preferences *** }
			PreferenceComment(#ID_TITLE$ + #CRLF$)

			; **********************************
			; *** PREFS ************************
			; **********************************
			PreferenceGroup("Prefs")

			WritePreferenceQuad("Time",	Date())	; global / pw

			WritePreferenceInteger("IsOff",		GetGadgetState(#G_IsOff))
			WritePreferenceInteger("Panel",		GetGadgetState(#G_PANEL))

			WritePreferenceInteger("IsAlias",	GetGadgetItemState(#G_PrefsList, #PL_ALIAS))	; RS_Prefs\IsAlias
			WritePreferenceInteger("IsAlpha",	GetGadgetItemState(#G_PrefsList, #PL_ALPHA))	; RS_Prefs\IsAlpha
			WritePreferenceInteger("IsAuto",		GetGadgetItemState(#G_PrefsList, #PL_AUTO))	; RS_Prefs\IsAuto
			WritePreferenceInteger("IsBlink",	GetGadgetItemState(#G_PrefsList, #PL_BLINK))	; RS_Prefs\IsBlink
			WritePreferenceInteger("IsClear", 	GetGadgetItemState(#G_PrefsList, #PL_CLEAR))	; RS_Prefs\IsClear
			WritePreferenceInteger("IsClose",	GetGadgetItemState(#G_PrefsList, #PL_CLOSE))	; RS_Prefs\IsClose
			WritePreferenceInteger("IsESC",		GetGadgetItemState(#G_PrefsList, #PL_ESC))	; RS_Prefs\IsESC
			WritePreferenceInteger("IsTop",		GetGadgetItemState(#G_PrefsList, #PL_TOP))	; RS_Prefs\IsTop
			WritePreferenceInteger("IsHide",		GetGadgetItemState(#G_PrefsList, #PL_HIDE))	; RS_Prefs\IsHide
			WritePreferenceInteger("IsInfo",		GetGadgetItemState(#G_PrefsList, #PL_INFO))	; RS_Prefs\IsInfo
			WritePreferenceInteger("IsLimit",	GetGadgetItemState(#G_PrefsList, #PL_LIMIT))	; Limitsize
			WritePreferenceInteger("IsPos",		GetGadgetItemState(#G_PrefsList, #PL_POS))	; RS_Prefs\IsPos
			WritePreferenceInteger("IsRaw",		GetGadgetItemState(#G_PrefsList, #PL_RAW))	; Resize
			WritePreferenceInteger("IsRecent",	GetGadgetItemState(#G_PrefsList, #PL_RECENT)); RS_Prefs\IsRecent
			WritePreferenceInteger("IsExist",	GetGadgetItemState(#G_PrefsList, #PL_EXIST))	; RS_Prefs\IsExist
			WritePreferenceInteger("IsSave", 	GetGadgetItemState(#G_PrefsList, #PL_SAVE))	; RS_Prefs\IsSave
			WritePreferenceInteger("IsShadow", 	GetGadgetItemState(#G_PrefsList, #PL_SHADOW)); grey

			WritePreferenceInteger("PosX",	WindowX(#W_MAIN))
			WritePreferenceInteger("PosY",	WindowY(#W_MAIN))

			WritePreferenceInteger("KeyList",	GetGadgetState(#G_KeyList))
			WritePreferenceInteger("FmtList",	GetGadgetState(#G_FmtList))

			; **********************************
			; *** RECENT ***********************
			; **********************************
			PreferenceGroup("Recent")
			If	GetGadgetItemState(#G_PrefsList, #PL_RECENT)	&	#PB_ListIcon_Checked	; save recent files?
				With	RS_Image
					i	=	CountGadgetItems(#G_FILE)	-	1
					While	i	>=	0
						WritePreferenceString(Str(i), GetGadgetItemText(#G_FILE, i))
						i	-	1
					Wend
				EndWith
			EndIf

			; **********************************
			; *** PASSWORD *********************
			; **********************************
			PreferenceGroup("PW")
			WritePreferenceInteger("IsPWFreeAuto",	GetGadgetState(#G_IsPWFreeAuto))
			WritePreferenceInteger("IsPWSaveJPG",	GetGadgetState(#G_IsPWSaveJPG))
			WritePreferenceInteger("IsPWTime",		GetGadgetState(#G_IsPWTime))
			WritePreferenceInteger("IsPWRestore",	GetGadgetState(#G_IsPWRestore))
			If	GetGadgetState(#G_IsPWRestore)	=	#PB_Checkbox_Checked
				Password$	=	GetGadgetText(#G_Password)	; Password?
				If	Password$
					Password$	=	Chr(Random(126,33)) + Password$ + Chr(Random(126,33))
					Password$	=	ReverseString(Password$)
					Str_Crypt(@Password$)
					WritePreferenceString("DefPass",	Password$)	; write password
				EndIf
			EndIf

			; **********************************
			; *** TOOLS ************************
			; **********************************
			PreferenceGroup("Tools")
			WritePreferenceInteger("IsAlpha",	GetGadgetState(#G_IsAlpha))	:	WritePreferenceInteger("DefAlpha",	GetGadgetState(#G_DefAlpha))
			WritePreferenceInteger("IsAngle",	GetGadgetState(#G_IsAngle))	:	WritePreferenceInteger("DefAngle",	GetGadgetState(#G_DefAngle))
			WritePreferenceInteger("IsFlip",		GetGadgetState(#G_IsFlip))		:	WritePreferenceInteger("DefFlipMode",GetGadgetState(#G_DefFlipMode))
			WritePreferenceInteger("IsZoom",		GetGadgetState(#G_IsZoom))		:	WritePreferenceInteger("DefZoom",	GetGadgetState(#G_DefZoom))

			i	=	#Null
			If	GetGadgetState(#G_IsGhost)		:	i	|	#Flag_Ghost		:	EndIf
			If	GetGadgetState(#G_IsGhostC)	:	i	|	#Flag_GhostC	:	EndIf
			If	GetGadgetState(#G_IsGhostL)	:	i	|	#Flag_GhostL	:	EndIf
			If	GetGadgetState(#G_IsGhostR)	:	i	|	#Flag_GhostR	:	EndIf
			If	GetGadgetState(#G_IsGhostT)	:	i	|	#Flag_GhostT	:	EndIf
			If	GetGadgetState(#G_IsGhostB)	:	i	|	#Flag_GhostB	:	EndIf
			WritePreferenceInteger("IsGhost",i)	:	WritePreferenceInteger("DefGhost",	GetGadgetState(#G_DefGhost))

			WritePreferenceInteger("IsCrop",	GetGadgetState(#G_IsCrop))
			WritePreferenceInteger("IsCropL",GetGadgetState(#G_IsCropL))	:	WritePreferenceInteger("DefCropL",	GetGadgetState(#G_DefCropL))
			WritePreferenceInteger("IsCropR",GetGadgetState(#G_IsCropR))	:	WritePreferenceInteger("DefCropR",	GetGadgetState(#G_DefCropR))
			WritePreferenceInteger("IsCropT",GetGadgetState(#G_IsCropT))	:	WritePreferenceInteger("DefCropT",	GetGadgetState(#G_DefCropT))
			WritePreferenceInteger("IsCropB",GetGadgetState(#G_IsCropB))	:	WritePreferenceInteger("DefCropB",	GetGadgetState(#G_DefCropB))

			WritePreferenceInteger("IsShadow",	GetGadgetState(#G_IsShadow))	:	WritePreferenceInteger("DefShadow",	GetGadgetState(#G_DefShadow))
			WritePreferenceInteger("IsShadowX",	GetGadgetState(#G_IsShadowX))	:	WritePreferenceInteger("DefShadowX",GetGadgetState(#G_DefShadowX))
			WritePreferenceInteger("IsShadowY",	GetGadgetState(#G_IsShadowY))	:	WritePreferenceInteger("DefShadowY",GetGadgetState(#G_DefShadowY))
			WritePreferenceInteger("DefShadowLumen",GetGadgetState(#G_DefShadowLumen))

			WritePreferenceInteger("IsForm",		GetGadgetState(#G_IsForm))		:	WritePreferenceInteger("DefFormMode",	GetGadgetState(#G_DefFormMode))
			WritePreferenceInteger("IsBorder",	GetGadgetState(#G_IsBorder))	:	WritePreferenceInteger("DefBorder",		GetGadgetState(#G_DefBorder))		:	WritePreferenceLong("DefBorderRGB",	GetGadgetData(#G_DefBorderRGB))
			WritePreferenceInteger("IsCut",		GetGadgetState(#G_IsCut))		:	WritePreferenceInteger("DefCutMode",	GetGadgetState(#G_DefCutMode))	:	WritePreferenceLong("DefCutRGB",		GetGadgetData(#G_DefCutRGB))

			; **********************************
			; *** COLORS ***********************
			; **********************************
			PreferenceGroup("Colors")
			WritePreferenceInteger("IsEncode",	GetGadgetState(#G_IsEncode))	:	WritePreferenceInteger("DefEncodeMode",GetGadgetState(#G_DefEncodeMode))	:	WritePreferenceInteger("IsFloyd", GetGadgetState(#G_IsFloyd))
			WritePreferenceInteger("IsShift",	GetGadgetState(#G_IsShift))	:	WritePreferenceInteger("DefShiftMask",	RS_Image\DefShiftMask)
			WritePreferenceInteger("IsGrey",		GetGadgetState(#G_IsGrey))		:	WritePreferenceInteger("DefGreyMode",	GetGadgetState(#G_DefGreyMode))
			WritePreferenceInteger("IsInvert",	GetGadgetState(#G_IsInvert))	:	WritePreferenceInteger("DefInvertMode",GetGadgetState(#G_DefInvertMode))
			WritePreferenceInteger("IsFalse",	GetGadgetState(#G_IsFalse))	:	WritePreferenceInteger("DefFalseMode",	GetGadgetState(#G_DefFalseMode))
			WritePreferenceInteger("IsFilter",	GetGadgetState(#G_IsFilter))	:	WritePreferenceInteger("DefFilterMode",GetGadgetState(#G_DefFilterMode))
			WritePreferenceInteger("IsPale",		GetGadgetState(#G_IsPale))		:	WritePreferenceInteger("DefPale",		GetGadgetState(#G_DefPale))	:	WritePreferenceInteger("DefPaleMode",	GetGadgetState(#G_DefPaleMode))
			WritePreferenceInteger("IsShine",	GetGadgetState(#G_IsShine))	:	WritePreferenceInteger("DefShine",		GetGadgetState(#G_DefShine))	:	WritePreferenceInteger("DefShineMode",	GetGadgetState(#G_DefShineMode))
			WritePreferenceInteger("IsSwap",		GetGadgetState(#G_IsSwap))		:	WritePreferenceInteger("DefSwapMode",	GetGadgetState(#G_DefSwapMode))
			WritePreferenceInteger("IsContrast",GetGadgetState(#G_IsContrast)):	WritePreferenceLong("DefContrast",		GetGadgetState(#G_DefContrast))
			WritePreferenceInteger("IsClear",	GetGadgetState(#G_IsClear))	:	WritePreferenceLong("DefClearRGB",		GetGadgetData(#G_DefClearRGB)):	WritePreferenceInteger("DefClearRange",GetGadgetState(#G_DefClearRange))	; * Data * Clear ImageGadget(Color)
			WritePreferenceInteger("IsColor",	GetGadgetState(#G_IsColor))	:	WritePreferenceLong("DefColor",			GetGadgetState(#G_DefColor))	:	WritePreferenceLong("DefColorRGB",	GetGadgetData(#G_DefColorRGB))	; * Data * Colorize ImageGadget(Color)

			For	i	=	0	To	15
				WritePreferenceLong(Str(i), RS_Image\cRGBA[i])
			Next

			; **********************************
			; *** ANIM *************************
			; **********************************
			PreferenceGroup("Anim")
			WritePreferenceInteger("IsAnimFrame",	GetGadgetState(#G_IsAnimFrame))	:	WritePreferenceInteger("DefAnimFrame",	GetGadgetState(#G_DefAnimFrame))
			WritePreferenceInteger("IsAnimDelay",	GetGadgetState(#G_IsAnimDelay))	:	WritePreferenceInteger("DefAnimDelay",	GetGadgetState(#G_DefAnimDelay))
			WritePreferenceInteger("IsAnimStart",	GetGadgetState(#G_IsAnimStart))	:	WritePreferenceInteger("DefAnimStart",	GetGadgetState(#G_DefAnimStart))
			WritePreferenceInteger("IsAnimNumb",	GetGadgetState(#G_IsAnimNumb))	:	WritePreferenceInteger("DefAnimNumb",	GetGadgetState(#G_DefAnimNumb))
			WritePreferenceInteger("IsAnimLoop",	GetGadgetState(#G_IsAnimLoop))	; PingPong
			WritePreferenceInteger("DefMenuID",		RS_Image\DefMenuID)
			WritePreferenceFloat("DefFrameX",		GetGadgetState(#G_FrameX))
			WritePreferenceInteger("IsFrameBorder",GetGadgetState(#G_FrameBorder))
			WritePreferenceInteger("IsFrameNumber",GetGadgetState(#G_FrameNumber))

			; **********************************
			; *** TOP LIST *********************
			; **********************************
			PreferenceGroup("Top")
			WritePreferenceInteger("ID",	RS_Image\TopID)

			ForEach	RS_Image\Top()

				PreferenceGroup("Top" + Str(ListIndex(RS_Image\Top())))	; TopGroup ID

				With	RS_Image\Top()
					WritePreferenceFloat("DefZoomX",	\DefZoomX)
					WritePreferenceFloat("DefZoomY",	\DefZoomY)

					WritePreferenceInteger("Count",	\Count)

					WritePreferenceInteger("IsCrop",	\IsCrop)
					WritePreferenceInteger("CropB",	\DefCropB)
					WritePreferenceInteger("CropL",	\DefCropL)
					WritePreferenceInteger("CropR",	\DefCropR)
					WritePreferenceInteger("CropT",	\DefCropT)

					WritePreferenceInteger("DefAnimDelay",	\DefAnimDelay)
					WritePreferenceInteger("DefAnimFrame",	\DefAnimFrame)
					WritePreferenceInteger("DefAnimNumb",	\DefAnimNumb)
					WritePreferenceInteger("DefAnimStart",	\DefAnimStart)
					WritePreferenceInteger("IsAnimLoop",	\IsAnimLoop)

					WritePreferenceInteger("DefAngle",	\DefAngle)
					WritePreferenceInteger("DefAlpha",	\DefAlpha)

					WritePreferenceInteger("IsBorder",		\IsBorder)
					WritePreferenceInteger("DefBorder",		\DefBorder)
					WritePreferenceInteger("DefBorderRGB",	\DefBorderRGB)

					WritePreferenceInteger("IsFalse",		\IsFalse)
					WritePreferenceInteger("DefFalseMode",	\DefFalseMode)

					WritePreferenceInteger("IsFilter",		\IsFilter)
					WritePreferenceInteger("DefFilterMode",\DefFilterMode)

					WritePreferenceInteger("DefFlipMode",	\DefFlipMode)

					WritePreferenceInteger("IsForm",			\IsForm)
					WritePreferenceInteger("DefFormMode",	\DefFormMode)

					WritePreferenceInteger("IsGhost",	\IsGhost)
					WritePreferenceInteger("DefGhost",	\DefGhost)

					WritePreferenceInteger("IsGrey",			\IsGrey)
					WritePreferenceInteger("DefGreyMode",	\DefGreyMode)

					WritePreferenceInteger("IsInvert",		\IsInvert)
					WritePreferenceInteger("DefInvertMode",\DefInvertMode)

					WritePreferenceInteger("DefPale",	\DefPale)
					WritePreferenceInteger("DefShine",	\DefShine)
					WritePreferenceInteger("Height",		\RealHeight)

					WritePreferenceInteger("IsClear",		\IsClear)
					WritePreferenceLong("DefClearRGB",		\DefClearRGB)
					WritePreferenceInteger("DefClearRange",\DefClearRange)

					WritePreferenceInteger("PosX",	\PosX)
					WritePreferenceInteger("PosY",	\PosY)
					WritePreferenceInteger("Width",	\RealWidth)

					WritePreferenceLong("DefColorRGB",		\DefColorRGB)
					WritePreferenceInteger("DefContrast",	\DefContrast)

					WritePreferenceInteger("IsShadow",			\IsShadow)
					WritePreferenceInteger("DefShadow",			\DefShadow)
					WritePreferenceInteger("DefShadowLumen",	\DefShadowLumen)
					WritePreferenceInteger("DefShadowX",		\DefShadowX)
					WritePreferenceInteger("DefShadowY",		\DefShadowY)

					WritePreferenceInteger("IsCut",		\IsCut)
					WritePreferenceInteger("DefCutMode",\DefCutMode)
					WritePreferenceLong("DefCutRGB",		\DefCutRGB)

					WritePreferenceQuad("Access",		\Access)
					WritePreferenceQuad("Added",		\Added)
					WritePreferenceString("File",		\File$)
					WritePreferenceString("Format",	\Format$)
					WritePreferenceString("Title",	\Title$)
				EndWith
			Next
			;}
			; ==========================
			ClosePreferences()
		EndIf

	Else	;#G_PrefsLoad, #G_PrefsDefault ************************

		OpenPreferences(PrefsPath$, #PB_Preference_GroupSeparator)
		; ================================================
		;{ *** Load Preferences / Default Preferences *** }

		PreferenceGroup("Prefs")
		;{ *** PREFS *********************** }

		RS_Prefs\Time	=	ReadPreferenceQuad("Time",	0)	; global / pw

		RS_Image\IsOff	=	ReadPreferenceInteger("IsOff",	0)

		If	Mode	<>	#G_PrefsDefault
			SetGadgetState(#G_PANEL,	ReadPreferenceInteger("Panel",	0))
		EndIf

		With	RS_Prefs

			\IsAlias	=	ReadPreferenceInteger("IsAlias",	0)
			\IsAlpha	=	ReadPreferenceInteger("IsAlpha",	0)
			\IsAuto	=	ReadPreferenceInteger("IsAuto",	#PB_ListIcon_Checked)
			\IsBlink	=	ReadPreferenceInteger("IsBlink",	0)
			\IsClear	=	ReadPreferenceInteger("IsClear",	0)
			\IsClose	=	ReadPreferenceInteger("IsClose",	#PB_ListIcon_Checked)
			\IsESC	=	ReadPreferenceInteger("IsESC",	#PB_ListIcon_Checked)
			\IsTop	=	ReadPreferenceInteger("IsTop",	#PB_ListIcon_Checked)
			\IsHide	=	ReadPreferenceInteger("IsHide",	#PB_ListIcon_Checked)
			\IsInfo	=	ReadPreferenceInteger("IsInfo",	#PB_ListIcon_Checked)
			\IsLimit	=	ReadPreferenceInteger("IsLimit",	#PB_ListIcon_Checked)
			\IsPos	=	ReadPreferenceInteger("IsPos",	0)
			\IsRaw	=	ReadPreferenceInteger("IsRaw",	0)
			\IsRecent=	ReadPreferenceInteger("IsRecent",#PB_ListIcon_Checked)
			\IsExist	=	ReadPreferenceInteger("IsExist",	0)
			\IsSave	=	ReadPreferenceInteger("IsSave",	#PB_ListIcon_Checked)
			\IsShadow=	ReadPreferenceInteger("IsShadow",#PB_ListIcon_Checked)

			If	(\IsPos  & #PB_ListIcon_Checked)
				\PosX	=	ReadPreferenceInteger("PosX",	0)
				\PosY	=	ReadPreferenceInteger("PosY",	0)
			EndIf

			SetGadgetState(#G_KeyList,	ReadPreferenceInteger("KeyList", 0))
			SetGadgetState(#G_FmtList,	ReadPreferenceInteger("FmtList", 0))

		EndWith
		;}

		PreferenceGroup("PW")
		;{ *** PASSWORD *********************** }

		With	RS_PW

			\IsPWFreeAuto	=	ReadPreferenceInteger("IsPWFreeAuto",	#PB_Checkbox_Checked)
			\IsPWSaveJPG	=	ReadPreferenceInteger("IsPWSaveJPG",	0)
			\IsPWTime		=	ReadPreferenceInteger("IsPWTime",		#PB_Checkbox_Checked)
			\IsPWRestore	=	ReadPreferenceInteger("IsPWRestore",	0)

			If	(\IsPWRestore = #PB_Checkbox_Checked)
				Password$	=	ReadPreferenceString("DefPass",	#Null$)
				If	Password$
					Str_Crypt(@Password$)
					Password$	=	ReverseString(Password$)
					Password$	=	Mid(Password$, 2, Len(Password$) - 2)
				EndIf
			EndIf
			; must after IsPWRestore!
			If	(\IsPWTime = #PB_Checkbox_Checked)	And	(\IsPWRestore = #PB_Checkbox_Checked)	And	Len(Password$)
				\PWTime	=	Date()	-	RS_Prefs\Time
				If	\PWTime	=>	#MAX_PWTIME
					Password$	=	#Null$
					SetGadgetText(#G_Password, #Null$)
					SetGadgetText(#G_PassInfo, "The password has expired and was deleted!")
				Else
					SetGadgetText(#G_PassInfo, "The password would have expired in: " + Tools::StrTime((#MAX_PWTIME - \PWTime) * 1000) + ", expiration time was reset to: " + Str(#MAX_PWTIME / 3600) + "h")
				EndIf
			Else
				SetGadgetText(#G_PassInfo,  #Null$)
			EndIf
		EndWith
		;}

		PreferenceGroup("Tools")
		;{ *** TOOLS *********************** }

		With	RS_Image

			\IsAlpha	=	ReadPreferenceInteger("IsAlpha",	#PB_Checkbox_Unchecked)	:	\DefAlpha	=	ReadPreferenceInteger("DefAlpha",	100)
			\IsAngle	=	ReadPreferenceInteger("IsAngle",	#PB_Checkbox_Unchecked)	:	\DefAngle	=	ReadPreferenceInteger("DefAngle",	0)
			\IsFlip	=	ReadPreferenceInteger("IsFlip",	#PB_Checkbox_Unchecked)	:	\DefFlipMode=	ReadPreferenceInteger("DefFlipMode",0)
			\IsZoom	=	ReadPreferenceInteger("IsZoom",	#PB_Checkbox_Unchecked)	:	\DefZoom		=	ReadPreferenceInteger("DefZoom",		100)

			i	=	ReadPreferenceInteger("IsGhost",	%111110)	:	\DefGhost	=	ReadPreferenceInteger("DefGhost",	16)	; Ghost		;1
			\IsGhost=Bool(i	&	#Flag_Ghost)	;*	#PB_Checkbox_Checked	;2
			\IsGhostC	=	Bool(i	&	#Flag_GhostC)	;*	#PB_Checkbox_Checked	;4
			\IsGhostL	=	Bool(i	&	#Flag_GhostL)	;*	#PB_Checkbox_Checked	;8
			\IsGhostR	=	Bool(i	&	#Flag_GhostR)	;*	#PB_Checkbox_Checked	;16
			\IsGhostT	=	Bool(i	&	#Flag_GhostT)	;*	#PB_Checkbox_Checked	;32
			\IsGhostB	=	Bool(i	&	#Flag_GhostB)	;*	#PB_Checkbox_Checked	;64

			\IsCrop	=	ReadPreferenceInteger("IsCrop",	#PB_Checkbox_Unchecked)
			\IsCropL	=	ReadPreferenceInteger("IsCropL",	#PB_Checkbox_Unchecked)	:	\DefCropL	=	ReadPreferenceInteger("DefCropL",	1)
			\IsCropR	=	ReadPreferenceInteger("IsCropR",	#PB_Checkbox_Unchecked)	:	\DefCropR	=	ReadPreferenceInteger("DefCropR",	1)
			\IsCropT	=	ReadPreferenceInteger("IsCropT",	#PB_Checkbox_Unchecked)	:	\DefCropT	=	ReadPreferenceInteger("DefCropT",	1)
			\IsCropB	=	ReadPreferenceInteger("IsCropB",	#PB_Checkbox_Unchecked)	:	\DefCropB	=	ReadPreferenceInteger("DefCropB",	1)

			\IsShadow	=	ReadPreferenceInteger("IsShadow",	#PB_Checkbox_Unchecked)	:	\DefShadow	=	ReadPreferenceInteger("DefShadow",	100)	; Percent
			\IsShadowX	=	ReadPreferenceInteger("IsShadowX",	#PB_Checkbox_Checked)	:	\DefShadowX	=	ReadPreferenceInteger("DefShadowX",	8)
			\IsShadowY	=	ReadPreferenceInteger("IsShadowY",	#PB_Checkbox_Checked)	:	\DefShadowY	=	ReadPreferenceInteger("DefShadowY",	8)
			\DefShadowLumen	=	ReadPreferenceInteger("DefShadowLumen",	16)

			\IsForm	=	ReadPreferenceInteger("IsForm",	#PB_Checkbox_Unchecked)	:	\DefFormMode=	ReadPreferenceInteger("DefFormMode",0)
			\IsBorder=	ReadPreferenceInteger("IsBorder",#PB_Checkbox_Unchecked)	:	\DefBorder	=	ReadPreferenceInteger("DefBorder",	4)	:	\DefBorderRGB	=	ReadPreferenceLong("DefBorderRGB",	#Black)
			\IsCut	=	ReadPreferenceInteger("IsCut",	#PB_Checkbox_Unchecked)	:	\DefCutMode	=	ReadPreferenceInteger("DefCutMode",	0)	:	\DefCutRGB		=	ReadPreferenceLong("DefCutRGB", 		#Magenta)

		EndWith
		;}

		PreferenceGroup("Colors")
		;{ *** COLORS *********************** }

		With	RS_Image
			\IsEncode=	ReadPreferenceInteger("IsEncode",#PB_Checkbox_Unchecked)	:	\DefEncodeMode=	ReadPreferenceInteger("DefEncodeMode",	3)	:	\IsFloyd		=	ReadPreferenceInteger("IsFloyd",		#PB_Checkbox_Unchecked)
			\IsShift	=	ReadPreferenceInteger("IsShift",	#PB_Checkbox_Unchecked)	:	\DefShiftMask	=	ReadPreferenceInteger("DefShiftMask",	%00001111)
			\IsGrey	=	ReadPreferenceInteger("IsGrey",	#PB_Checkbox_Unchecked)	:	\DefGreyMode	=	ReadPreferenceInteger("DefGreyMode",	0)
			\IsInvert=	ReadPreferenceInteger("IsInvert",#PB_Checkbox_Unchecked)	:	\DefInvertMode	=	ReadPreferenceInteger("DefInvertMode",	0)
			\IsFalse	=	ReadPreferenceInteger("IsFalse",	#PB_Checkbox_Unchecked)	:	\DefFalseMode	=	ReadPreferenceInteger("DefFalseMode",	0)
			\IsFilter=	ReadPreferenceInteger("IsFilter",#PB_Checkbox_Unchecked)	:	\DefFilterMode	=	ReadPreferenceInteger("DefFilterMode",	0)
			\IsPale	=	ReadPreferenceInteger("IsPale",	#PB_Checkbox_Unchecked)	:	\DefPale			=	ReadPreferenceInteger("DefPale",			50)	:	\DefPaleMode		=	ReadPreferenceInteger("DefPaleMode",	0)
			\IsShine	=	ReadPreferenceInteger("IsShine",	#PB_Checkbox_Unchecked)	:	\DefShine		=	ReadPreferenceInteger("DefShine",		32)	:	\DefShineMode		=	ReadPreferenceInteger("DefShineMode",	0)
			\IsSwap	=	ReadPreferenceInteger("IsSwap",	#PB_Checkbox_Unchecked)	:	\DefSwapMode	=	ReadPreferenceInteger("DefSwapMode",	0)
			\IsClear	=	ReadPreferenceInteger("IsClear",	#PB_Checkbox_Unchecked)	:	\DefClearRGB	=	ReadPreferenceInteger("DefClearRGB",	#Magenta):\DefClearRange	=	ReadPreferenceInteger("DefClearRange", 0)
			\IsColor	=	ReadPreferenceInteger("IsColor",	#PB_Checkbox_Unchecked)	:	\DefColor		=	ReadPreferenceInteger("DefColor",		50)	:	\DefColorRGB		=	ReadPreferenceInteger("DefColorRGB",	0)
			\IsContrast=ReadPreferenceInteger("IsContrast",#PB_Checkbox_Unchecked):	\DefContrast	=	ReadPreferenceInteger("DefContrast",	32)
			If	Mode	<>	#G_PrefsDefault
				For	i	=	0	To	15
					RS_Image\cRGBA[i]	=	ReadPreferenceLong(Str(i), #Black)
				Next
			EndIf
		EndWith
		;}

		PreferenceGroup("Anim")
		;{ *** ANIM ************************ }
		With	RS_Image
			\IsAnimFrame	=	ReadPreferenceInteger("IsAnimFrame",#PB_Checkbox_Unchecked)	:	\DefAnimFrame	=	ReadPreferenceInteger("DefAnimFrame",	1)	; GIF-Anim
			\IsAnimDelay	=	ReadPreferenceInteger("IsAnimDelay",#PB_Checkbox_Unchecked)	:	\DefAnimDelay	=	ReadPreferenceInteger("DefAnimDelay",	50); GIF-Anim
			\IsAnimStart	=	ReadPreferenceInteger("IsAnimStart",#PB_Checkbox_Unchecked)	:	\DefAnimStart	=	ReadPreferenceInteger("DefAnimStart",	0)	; GIF-Anim
			\IsAnimNumb		=	ReadPreferenceInteger("IsAnimNumb",	#PB_Checkbox_Unchecked)	:	\DefAnimNumb	=	ReadPreferenceInteger("DefAnimNumb",	0)	; GIF-Anim
			\IsAnimLoop		=	ReadPreferenceInteger("IsAnimLoop",	#PB_Checkbox_Unchecked)	; PingPong
			SetMenuItemState(#MNU_SIZE, \DefMenuID, 0)	; !!
			\DefMenuID		=	ReadPreferenceInteger("DefMenuID",		0)	; 0 = 1.0 default framesize
			\DefFrameX		=	ReadPreferenceFloat("DefFrameX",			8.0)
			\IsFrameBorder	=	ReadPreferenceInteger("IsFrameBorder",	0)
			\IsFrameNumber	=	ReadPreferenceInteger("IsFrameNumber",	0)
		EndWith
		;}

		; ----------------------------------
		; *** not if used default-prefs! ***
		; ----------------------------------
		If	Mode	<>	#G_PrefsDefault
			PreferenceGroup("Recent")
			;{ *** RECENT *********************** }
			i	=	0
			Repeat
				t$	=	ReadPreferenceString(Str(i),	#Null$)
				If	t$
					Gadget_AddFile(#G_FILE, t$, 32, -1)
				EndIf
				i	+	1
			Until	t$	=	""
			;}
			PreferenceGroup("Top")
			;{ *** TOP LIST ********************* }
			RS_Image\TopID	=	ReadPreferenceInteger("ID", 0)

			ClearList(RS_Image\Top())

			While	PreferenceGroup("Top" + Str(ListSize(RS_Image\Top())))	; TopGroup ID
				AddElement(RS_Image\Top())
				With	RS_Image\Top()
					\Access		=	ReadPreferenceQuad("Access",	0)
					\Added		=	ReadPreferenceQuad("Added",	0);#PB_Compiler_Date)
					\Count		=	ReadPreferenceInteger("Count",0)
					\DefAlpha	=	ReadPreferenceInteger("DefAlpha",	0)
					\DefAngle	=	ReadPreferenceInteger("DefAngle",	0)
					\DefAnimDelay=	ReadPreferenceInteger("DefAnimDelay",	0)
					\DefAnimFrame=	ReadPreferenceInteger("DefAnimFrame",	0)
					\DefAnimNumb=	ReadPreferenceInteger("DefAnimNumb",	0)
					\DefAnimStart=	ReadPreferenceInteger("DefAnimStart",	0)
					\IsAnimLoop	=	ReadPreferenceInteger("IsAnimLoop",	0)

					\DefColorRGB=	ReadPreferenceInteger("DefColorRGB",0)
					\DefContrast=	ReadPreferenceInteger("DefContrast",0)

					\IsCrop	=	ReadPreferenceInteger("IsCrop",	0)
					\DefCropB=	ReadPreferenceInteger("CropB",	0)
					\DefCropL=	ReadPreferenceInteger("CropL",	0)
					\DefCropR=	ReadPreferenceInteger("CropR",	0)
					\DefCropT=	ReadPreferenceInteger("CropT",	0)

					\DefFalseMode	=	ReadPreferenceInteger("DefFalseMode",	0)
					\DefFilterMode	=	ReadPreferenceInteger("DefFilterMode",	0)
					\DefFlipMode	=	ReadPreferenceInteger("DefFlipMode",	0)

					\DefPale		=	ReadPreferenceInteger("DefPale",	0)
					\DefShine	=	ReadPreferenceInteger("DefShine",0)
					\DefZoomX	=	ReadPreferenceFloat("DefZoomX",	0);1.0)
					\DefZoomY	=	ReadPreferenceFloat("DefZoomY",	0);1.0)
					\File$		=	ReadPreferenceString("File",		#Null$)
					\Format$		=	ReadPreferenceString("Format",	#Null$)
					\IsBorder	=	ReadPreferenceInteger("IsBorder",0)	:	\DefBorder	=	ReadPreferenceInteger("DefBorder",	0)	:	\DefBorderRGB	=	ReadPreferenceInteger("DefBorderRGB",	0)
					\IsClear		=	ReadPreferenceInteger("IsClear",	0)	:	\DefClearRGB=	ReadPreferenceInteger("DefClearRGB",0)	:	\DefClearRange	=	ReadPreferenceInteger("DefClearRange",0)
					\IsFalse		=	ReadPreferenceInteger("IsFalse",	0)
					\IsFilter	=	ReadPreferenceInteger("IsFilter",0)
					\IsForm		=	ReadPreferenceInteger("IsForm",	0)	:	\DefFormMode		=	ReadPreferenceInteger("DefFormMode",	0)
					\IsGhost		=	ReadPreferenceInteger("IsGhost",	0)	:	\DefGhost	=	ReadPreferenceInteger("DefGhost",0)
					\IsGrey		=	ReadPreferenceInteger("IsGrey",	0)
					\IsInvert	=	ReadPreferenceInteger("IsInvert",0)
					\IsShadow	=	ReadPreferenceInteger("IsShadow",0)	:	\DefShadow	=	ReadPreferenceInteger("DefShadow",	0)	:	\DefShadowX	=	ReadPreferenceInteger("DefShadowX", 0)	:	\DefShadowY	=	ReadPreferenceInteger("DefShadowY", 0)	:	\DefShadowLumen	=	ReadPreferenceInteger("DefShadowLumen", 0)
					\IsCut		=	ReadPreferenceInteger("IsCut",	0)	:	\DefCutMode	=	ReadPreferenceInteger("DefCutMode", 0)	:	\DefCutRGB	=	ReadPreferenceLong("DefCutRGB", 0)
					\PosX			=	ReadPreferenceInteger("PosX",		0)
					\PosY			=	ReadPreferenceInteger("PosY",		0)
					\RealHeight	=	ReadPreferenceInteger("Height",	0)
					\RealWidth	=	ReadPreferenceInteger("Width",	0)
					\Title$		=	ReadPreferenceString("Title",		#Null$)

					\IsCrop = \DefCropB + \DefCropL + \DefCropR + \DefCropT	; for sort only

				EndWith
			Wend
			;}
		EndIf
		;}
		; ================================================
		ClosePreferences()

		; **********************************
		; update gadgets
		; **********************************
		With	RS_Image

			; Tools
			SetGadgetState(#G_IsZoom,	\IsZoom)		:	SetGadgetState(#G_DefZoom,		\DefZoom)
			SetGadgetState(#G_IsFlip,	\IsFlip)		:	SetGadgetState(#G_DefFlipMode,\DefFlipMode)
			SetGadgetState(#G_IsAngle,	\IsAngle)	:	SetGadgetState(#G_DefAngle,	\DefAngle)
			SetGadgetState(#G_IsForm,	\IsForm)		:	SetGadgetState(#G_DefFormMode,\DefFormMode)
			SetGadgetState(#G_IsBorder,\IsBorder)	:	SetGadgetState(#G_DefBorder,	\DefBorder)		:	Gadget_SetColor(#G_DefBorderRGB, \DefBorderRGB)	; * Data *
			SetGadgetState(#G_IsCut,	\IsCut)		:	SetGadgetState(#G_DefCutMode,	\DefCutMode)	:	Gadget_SetColor(#G_DefCutRGB,		\DefCutRGB)		; * Data *

			SetGadgetState(#G_IsGhost,	\IsGhost)	:	SetGadgetState(#G_DefGhost,\DefGhost)
			SetGadgetState(#G_IsGhostC,\IsGhostC)
			SetGadgetState(#G_IsGhostL,\IsGhostL)
			SetGadgetState(#G_IsGhostR,\IsGhostR)
			SetGadgetState(#G_IsGhostT,\IsGhostT)
			SetGadgetState(#G_IsGhostB,\IsGhostB)

			SetGadgetState(#G_IsCrop,	\IsCrop)
			SetGadgetState(#G_IsCropL,	\IsCropL)	:	SetGadgetState(#G_DefCropL,\DefCropL)
			SetGadgetState(#G_IsCropR,	\IsCropR)	:	SetGadgetState(#G_DefCropR,\DefCropR)
			SetGadgetState(#G_IsCropT,	\IsCropT)	:	SetGadgetState(#G_DefCropT,\DefCropT)
			SetGadgetState(#G_IsCropB,	\IsCropB)	:	SetGadgetState(#G_DefCropB,\DefCropB)

			SetGadgetState(#G_IsShadow,	\IsShadow)	:	SetGadgetState(#G_DefShadow,	\DefShadow)	; Alpha
			SetGadgetState(#G_IsShadowX,	\IsShadowX)	:	SetGadgetState(#G_DefShadowX,	\DefShadowX)
			SetGadgetState(#G_IsShadowY,	\IsShadowY)	:	SetGadgetState(#G_DefShadowY,	\DefShadowY)
			SetGadgetState(#G_DefShadowLumen,	\DefShadowLumen)

			; Colors
			SetGadgetState(#G_IsEncode,\IsEncode)	:	SetGadgetState(#G_DefEncodeMode,	\DefEncodeMode)	:	SetGadgetState(#G_IsFloyd,	\IsFloyd)
			SetGadgetState(#G_IsShift,	\IsShift)

			SetGadgetState(#G_IsAlpha,	\IsAlpha)	:	SetGadgetState(#G_DefAlpha,		\DefAlpha)
			SetGadgetState(#G_IsFalse,	\IsFalse)	:	SetGadgetState(#G_DefFalseMode,	\DefFalseMode)
			SetGadgetState(#G_IsFilter,\IsFilter)	:	SetGadgetState(#G_DefFilterMode,	\DefFilterMode)

			SetGadgetState(#G_IsGrey,	\IsGrey)		:	SetGadgetState(#G_DefGreyMode,	\DefGreyMode)
			SetGadgetState(#G_IsInvert,\IsInvert)	:	SetGadgetState(#G_DefInvertMode,	\DefInvertMode)
			SetGadgetState(#G_IsPale,	\IsPale)		:	SetGadgetState(#G_DefPale,			\DefPale)	:	SetGadgetState(#G_DefPaleMode,	\DefPaleMode)
			SetGadgetState(#G_IsShine,	\IsShine)	:	SetGadgetState(#G_DefShine,		\DefShine)	:	SetGadgetState(#G_DefShineMode,\DefShineMode)
			SetGadgetState(#G_IsSwap,	\IsSwap)		:	SetGadgetState(#G_DefSwapMode,	\DefSwapMode)
			SetGadgetState(#G_IsContrast,\IsContrast):SetGadgetState(#G_DefContrast,	\DefContrast)

			SetGadgetState(#G_IsClear,	\IsClear)	:	Gadget_SetColor(#G_DefClearRGB,	\DefClearRGB)	:	SetGadgetState(#G_DefClearRange,\DefClearRange)
			SetGadgetState(#G_IsColor,	\IsColor)	:	SetGadgetState(#G_DefColor,		\DefColor)		:	Gadget_SetColor(#G_DefColorRGB, \DefColorRGB)

			; Anim
			SetGadgetState(#G_IsAnimFrame,\IsAnimFrame)	:	SetGadgetState(#G_DefAnimFrame,	\DefAnimFrame)
			SetGadgetState(#G_IsAnimDelay,\IsAnimDelay)	:	SetGadgetState(#G_DefAnimDelay,	\DefAnimDelay)
			SetGadgetState(#G_IsAnimStart,\IsAnimStart)	:	SetGadgetState(#G_DefAnimStart,	\DefAnimStart)
			SetGadgetState(#G_IsAnimNumb,	\IsAnimNumb)	:	SetGadgetState(#G_DefAnimNumb,	\DefAnimNumb)
			SetGadgetState(#G_IsAnimLoop,	\IsAnimLoop)	; PingPong
			SetMenuItemState(#MNU_SIZE,	\DefMenuID,	1)
			SetGadgetText(#G_FrameSize,	Mid(GetMenuItemText(#MNU_SIZE, \DefMenuID), 2, 3))
			SetGadgetState(#G_FrameX,		\DefFrameX)
			SetGadgetState(#G_FrameBorder,\IsFrameBorder)
			SetGadgetState(#G_FrameNumber,\IsFrameNumber)

			; All ON/OFF
			SetGadgetState(#G_IsOff,	\IsOff)
			;Gadget_DisableRegion(0, GadgetY(#G_DefZoom), GetGadgetAttribute(#G_PANEL, #PB_Panel_ItemWidth), GadgetY(#G_IsAnimFrame) + #GH, \IsOff)
			Gadget_DisableRange(#Gadget_Start, #Gadget_End, \IsOff)

		EndWith

		; Panel Password
		With	RS_PW
			SetGadgetState(#G_IsPWFreeAuto,	\IsPWFreeAuto)
			SetGadgetState(#G_IsPWRestore,	\IsPWRestore)
			SetGadgetState(#G_IsPWSaveJPG,	\IsPWSaveJPG)
			SetGadgetState(#G_IsPWTime,		\IsPWTime)
			If	\IsPWRestore	=	#PB_Checkbox_Checked
				SetGadgetText(#G_Password, Password$)
				XorCrypt::SetPassword(GetGadgetText(#G_Password))
			EndIf
		EndWith

		; Panel PREFS
		With	RS_Prefs

			SetGadgetItemState(#G_PrefsList,	#PL_ALIAS,	\IsAlias)
			SetGadgetItemState(#G_PrefsList,	#PL_ALPHA,	\IsAlpha)
			SetGadgetItemState(#G_PrefsList,	#PL_AUTO,	\IsAuto)
			SetGadgetItemState(#G_PrefsList,	#PL_BLINK,	\IsBlink)
			SetGadgetItemState(#G_PrefsList,	#PL_CLEAR,	\IsClear)
			SetGadgetItemState(#G_PrefsList,	#PL_CLOSE,	\IsClose)
			SetGadgetItemState(#G_PrefsList,	#PL_ESC,		\IsESC)
			SetGadgetItemState(#G_PrefsList,	#PL_TOP,		\IsTop)
			SetGadgetItemState(#G_PrefsList,	#PL_HIDE,	\IsHide)
			SetGadgetItemState(#G_PrefsList,	#PL_INFO,	\IsInfo)
			SetGadgetItemState(#G_PrefsList,	#PL_LIMIT,	\IsLimit)
			SetGadgetItemState(#G_PrefsList,	#PL_POS,		\IsPos)
			SetGadgetItemState(#G_PrefsList,	#PL_RAW,		\IsRaw)
			SetGadgetItemState(#G_PrefsList,	#PL_RECENT,	\IsRecent)
			SetGadgetItemState(#G_PrefsList,	#PL_EXIST,	\IsExist)
			SetGadgetItemState(#G_PrefsList,	#PL_SAVE,	\IsSave)
			SetGadgetItemState(#G_PrefsList,	#PL_SHADOW,	\IsShadow)

			If	(\IsPos		&	#PB_ListIcon_Checked)	:	ResizeWindow(#W_MAIN, \PosX, \PosY, #PB_Ignore, #PB_Ignore)	:	EndIf

			SetGadgetItemState(#G_PrefsList, #PL_INFO, \IsInfo)
			If	(\IsInfo & #PB_ListIcon_Checked)
				SetWindowCallback(@Win_Callback())
			Else
				SetWindowCallback(#Null)
				I_INFO(\Ver$)
			EndIf

		EndWith

		; Filecheck?
		If	(RS_Prefs\IsExist & #PB_ListIcon_Checked)
			i	=	#True
			While	i
				i	=	#False
				ForEach	RS_Image\Top()
					If	FindString(RS_Image\Top()\File$, "://")	=	0	And	FileSize(RS_Image\Top()\File$)	<=	0
						Top_Remove(ListIndex(RS_Image\Top()))
						i	=	#True
						Break
					EndIf
				Next
			Wend
			i	=	CountGadgetItems(#G_FILE)
			While	i	>	0
				i	-	1
				t$	=	GetGadgetItemText(#G_FILE, i)
				If	FindString(t$, "://")	=	0	And	FileSize(t$)	<=	0
					RemoveGadgetItem(#G_FILE, i)
					i	=	CountGadgetItems(#G_FILE)
				EndIf
			Wend
		EndIf

		Gadget_Update()

		; ⚪ ⚫

	EndIf

EndProcedure

RS_Prefs\Path$	=	GetPathPart(ProgramFilename()) + "AlPha2.prefs"

Define	Event, Gadget, *hG, x, y, i, t$, *Memory, Length.q, Pattern, w, h, xa, ya, PW, PH, iClipCount, n, IsShow
Define	Prefs$=RS_Prefs\Path$, Align.LV_COLUMN

With	RS_Image
	\MaxWidth	=	Tools::Max(640, GetSystemMetrics_(#SM_CXMAXIMIZED))
	\MaxHeight	=	Tools::Max(480, GetSystemMetrics_(#SM_CYMAXIMIZED))
	\MinWidth	=	16	;GetSystemMetrics_(#SM_CXMINIMIZED)/4
	\MinHeight	=	16	;GetSystemMetrics_(#SM_CYMINIMIZED)/4
EndWith

RS_Prefs\Ver$	=	FormatDate(#ID_TITLE$ + #XP$ + " © %dd-%mm-%yyyy / %hh:%ii:%ss by Testaware", #PB_Compiler_Date)

; ====================================================================
;{ *** GUI MAINWINDOW ***
OpenWindow(#W_MAIN, 0, 0, #WIN_W, #WIN_H, #ID_NAME$, #PB_Window_SystemMenu|#PB_Window_ScreenCentered|#PB_Window_Invisible)

LoadFont(#FNT_DEFAULT,	#Null$, 8)
LoadFont(#FNT_INFO,		"Courier new", 8)	; Info

SetGadgetFont(#PB_Default, FontID(#FNT_DEFAULT))

CreateStatusBar(0, WindowID(#W_MAIN))
AddStatusBarField(24)
AddStatusBarField(#WIN_W - (24 + 52))
AddStatusBarField(51)

SendMessage_(StatusBarID(0), #WM_SETFONT, FontID(#FNT_DEFAULT), 0)

I_INFO(RS_Prefs\Ver$);, #PB_StatusBar_Raised|#PB_StatusBar_Center)
I_STATE("Hello")

x	=	#X	:	y	=	#Y

ButtonGadget(#G_OPEN,	x, y, #GW, #GH, #C_OPEN$, #BS_FLAT)	:	x	+	#GW
ComboBoxGadget(#G_FILE, x, y, #WIN_W - (4 * x + 3 * #GW), #GH, #PB_ComboBox_Editable)	:	x	+	GadgetWidth(#G_FILE)

ButtonGadget(#G_SHOW, 		x, y, #GW, #GH, #C_SHOW$)	:	x	+	#GW
ButtonGadget(#G_PATH, 		x, y, #GW, #GH, #C_PATH$)	:	x	+	#GW
ButtonGadget(#G_REMOVE, 	x, y, #GW, #GH, #C_DELETE$):	x	+	#GW	+	#X

ButtonGadget(#G_CLIPBOARD, x, y, #GW, #GH, #C_CLIP$)	:	x	+	#GW
ButtonGadget(#G_PASTE, 		x, y, #GW, #GH, #C_STAR$)	;:	x	+	#GW	+	#X

ButtonGadget(#G_IsOff,	#WIN_W - (#X + #GW), y, #GW, #GH, "", #PB_Button_Toggle)	; ON/OFF

x	=	#X	:	y	=	#WIN_H	- (StatusBarHeight(0)	+	#GH	+	#Y)	+	3

ComboBoxGadget(#G_ImageInfo, x, y, #WIN_W - (x + #X), #GH)	:	SetGadgetFont(#G_ImageInfo, FontID(#FNT_INFO))
SendMessage_(GadgetID(#G_ImageInfo), #CB_SETCUEBANNER, 0, @"Image informations")

y	=	2	*	#Y	+	#GH	+	2

PanelGadget(#G_PANEL, #X, y, #P_W, #P_H - StatusBarHeight(0)	+	#Y	-	y	+	2)
;}
; ====================================================================

; ********************************************************************
;{ PANEL: FAVORITES / TOP }
AddGadgetItem(#G_PANEL, #Panel_Top, #Panel_Top$)

h	=	#GH + 2 * #Y + 29

PW	=	GetGadgetAttribute(#G_PANEL, #PB_Panel_ItemWidth)
PH	=	GetGadgetAttribute(#G_PANEL, #PB_Panel_ItemHeight)

;Gadget	=	ContainerGadget(#PB_Any, 0, 0, PW, PH, #PB_Container_Single)

ListIconGadget(#G_TopList, 0, 0, PW, PH - #GH - 3 * #Y - 2, #Null$, PW * 0.1, #PB_ListIcon_FullRowSelect|#PB_ListIcon_AlwaysShowSelection|#PB_ListIcon_GridLines|#PB_ListIcon_HeaderDragDrop)

i	=	#G_TopList
SetWindowLongPtr_(GadgetID(i), #GWL_EXSTYLE, 0)
SetWindowPos_(GadgetID(i), 0, GadgetX(i), GadgetY(i), GadgetWidth(i), GadgetHeight(i), #SWP_FRAMECHANGED)

For	i	=	1	To	#TL_COUNT
	AddGadgetColumn(#G_TopList, i, #Null$, 0)
Next

SetWindowTheme_(GadgetID(#G_TopList), @"explorer", 0)
SetGadgetItemText(#G_TopList, -1, "ID",		#TL_ID)
SetGadgetItemText(#G_TopList, -1, "Title",	#TL_TITLE)
SetGadgetItemText(#G_TopList, -1, "Format",	#TL_FORMAT)
SetGadgetItemText(#G_TopList, -1, "Size",		#TL_SIZE)
SetGadgetItemText(#G_TopList, -1, "Zoom",		#TL_ZOOM)
SetGadgetItemText(#G_TopList, -1, "Alpha",	#TL_ALPHA)
SetGadgetItemText(#G_TopList, -1, "Angle",	#TL_ANGLE)
SetGadgetItemText(#G_TopList, -1, "Flip",		#TL_FLIP)
SetGadgetItemText(#G_TopList, -1, "Frame",	#TL_FRAME)
SetGadgetItemText(#G_TopList, -1, "Delay",	#TL_DELAY)
SetGadgetItemText(#G_TopList, -1, "Start",	#TL_START)
SetGadgetItemText(#G_TopList, -1, "Number",	#TL_NUMB)
SetGadgetItemText(#G_TopList, -1, "Loop",		#TL_LOOP)
SetGadgetItemText(#G_TopList, -1, "Clear",	#TL_CLEAR)
SetGadgetItemText(#G_TopList, -1, "Contrast",#TL_CONTRAST)
SetGadgetItemText(#G_TopList, -1, "Color",	#TL_COLOR)
SetGadgetItemText(#G_TopList, -1, "Pale",		#TL_PALE)
SetGadgetItemText(#G_TopList, -1, "Shine",	#TL_SHINE)
SetGadgetItemText(#G_TopList, -1, "Ghost",	#TL_GHOST)
SetGadgetItemText(#G_TopList, -1, "Shadow",	#TL_SHADOW)
SetGadgetItemText(#G_TopList, -1, "False",	#TL_FALSE)
SetGadgetItemText(#G_TopList, -1, "Filter",	#TL_FILTER)
SetGadgetItemText(#G_TopList, -1, "Grey",		#TL_GREY)
SetGadgetItemText(#G_TopList, -1, "Invert",	#TL_INVERT)
SetGadgetItemText(#G_TopList, -1, "Position",#TL_POSITION)
SetGadgetItemText(#G_TopList, -1, "Added",	#TL_ADDED)
SetGadgetItemText(#G_TopList, -1, "Access",	#TL_ACCESS)
SetGadgetItemText(#G_TopList, -1, "Count",	#TL_COUNT)
SetGadgetItemText(#G_TopList, -1, "Crop",		#TL_CROP)
SetGadgetItemText(#G_TopList, -1, "Form",		#TL_FORM)
SetGadgetItemText(#G_TopList, -1, "Border",	#TL_BORDER)
SetGadgetItemText(#G_TopList, -1, "Cut",		#TL_CUT)

x	=	2	:	y	=	((PH - GadgetHeight(#G_TopList))	-	#GH)	/	2	+	GadgetHeight(#G_TopList)	+	1
StringGadget(#G_TopTitle,	x, y, PW / 4, #GH, "")		:	x	+	GadgetWidth(#G_TopTitle)
ButtonGadget(#G_TopRename,	x, y, #GW, #GH, #C_EDIT$)	:	x	+	#GW
StringGadget(#G_TopFile,	x, y, PW - (x + 4 * #GW), #GH, "", #PB_String_ReadOnly)	:	x	+	GadgetWidth(#G_TopFile)
ButtonGadget(#G_TopShow,	x, y, #GW, #GH, #C_SHOW$)	:	x	+	#GW
ButtonGadget(#G_TopCopy,	x, y, #GW, #GH, #C_COPY$)	:	x	+	#GW
ButtonGadget(#G_TopPath,	x, y, #GW, #GH, #C_PATH$)	:	x	+	#GW
ButtonGadget(#G_TopRemove,	x, y, #GW, #GH, #C_DELETE$)

;CloseGadgetList()

;}
;*********************************************************************
;{ PANEL: TOOLS }
AddGadgetItem(#G_PANEL, #Panel_Tools, #Panel_Tools$)

h	=	PH	/	5

Gadget	=	ContainerGadget(#PB_Any, 0, 0, PW, h, #PB_Container_Single)

x	=	#X	:	y	=	(h - #GH) / 2

x	+	Gadget_Ideal(#G_IsZoom, #PB_GadgetType_CheckBox, x, y+3, "Zoom:")		:	SpinGadget(#G_DefZoom,	x, y, #SW+16, #GH,	1, 1000,	#PB_Spin_Numeric)	:	x	+	GadgetWidth(#G_DefZoom)	+	#XW	; 1% - 1000% (x10)
x	+	Gadget_Ideal(#G_IsAngle,#PB_GadgetType_CheckBox, x, y+3, "Rotate:")	:	SpinGadget(#G_DefAngle,	x, y, #SW-3, #GH, -360, 360, #PB_Spin_Numeric)	:	x	+	GadgetWidth(#G_DefAngle)+	#XW	; -360 - +360

x	+	Gadget_Ideal(#G_IsFlip, #PB_GadgetType_CheckBox, x+1, y+3, "Flip:")		+	4
ComboBoxGadget(#G_DefFlipMode, x, y, PW - (x + #X + 2), #GH)
AddGadgetItem(#G_DefFlipMode, -1, "Horizontal")	; #Flag_FlipX
AddGadgetItem(#G_DefFlipMode, -1, "Vertical")	; #Flag_FlipY
AddGadgetItem(#G_DefFlipMode, -1, "Mirroed")		; #Flag_FlipX | #Flag_FlipY

CloseGadgetList()

; ----------------------------------------------------------------------------------------------------------

Gadget	=	ContainerGadget(#PB_Any, 0, GadgetY(Gadget) + GadgetHeight(Gadget), PW, h, #PB_Container_Single)

x	=	#X	:	y	=	(h - #GH) / 2

x	+	Gadget_Ideal(#G_IsForm, #PB_GadgetType_CheckBox, x, y+3, "Form:")	:	ComboBoxGadget(#G_DefFormMode, x, y, #SW+19, #GH)	:	x	+	GadgetWidth(#G_DefFormMode)	+	#XW
AddGadgetItem(#G_DefFormMode, -1, "Circle")
AddGadgetItem(#G_DefFormMode, -1, "Ellipse")

x	+	Gadget_Ideal(#G_IsBorder,	#PB_GadgetType_CheckBox, x, y+3, "Border:")	:	SpinGadget(#G_DefBorder, x, y, #SW-4, #GH, 1, 64, #PB_Spin_Numeric)	:	x	+	#SW	:	CanvasGadget(#G_DefBorderRGB, x, y, #SW, #GH)	:	x	+	#SW	+	#XW

x	+	Gadget_Ideal(#G_IsCut,		#PB_GadgetType_CheckBox, x, y+3, "Cut:")		:	ComboBoxGadget(#G_DefCutMode, x, y, #SW-2, #GH)	:	x	+	GadgetWidth(#G_DefCutMode)	+	4	:	CanvasGadget(#G_DefCutRGB, x, y, PW - (x + 2 + #X), #GH)
AddGadgetItem(#G_DefCutMode, -1, "≠RGB")
AddGadgetItem(#G_DefCutMode, -1, "=RGB")

CloseGadgetList()

; ----------------------------------------------------------------------------------------------------------

Gadget	=	ContainerGadget(#PB_Any, 0, GadgetY(Gadget) + GadgetHeight(Gadget), PW, h, #PB_Container_Single)

x	=	#X	:	y	=	(h - #GH) / 2

x	+	Gadget_Ideal(#G_IsCrop,	#PB_GadgetType_CheckBox, x, y+3, "Crop")	:	x	+	#XW	+	2
x	+	Gadget_Ideal(#G_IsCropL,#PB_GadgetType_CheckBox, x, y+3, "Left:")	:	SpinGadget(#G_DefCropL,	x, y, #SW, #GH, 1, 100, #PB_Spin_Numeric)	:	x	+	#SW	+	#XW
x	+	Gadget_Ideal(#G_IsCropR,#PB_GadgetType_CheckBox, x, y+3, "Right:"):	SpinGadget(#G_DefCropR,	x, y, #SW, #GH, 1, 100, #PB_Spin_Numeric)	:	x	+	#SW	+	#XW
x	+	Gadget_Ideal(#G_IsCropT,#PB_GadgetType_CheckBox, x, y+3, "Top:")	:	SpinGadget(#G_DefCropT,	x, y, #SW, #GH, 1, 100, #PB_Spin_Numeric)	:	x	+	#SW	+	#XW
x	+	Gadget_Ideal(#G_IsCropB,#PB_GadgetType_CheckBox, x, y+3, "Buttom:"):	SpinGadget(#G_DefCropB,	x, y, PW - (x + 2 + #X), #GH, 1, 100, #PB_Spin_Numeric)

CloseGadgetList()

; ----------------------------------------------------------------------------------------------------------

Gadget	=	ContainerGadget(#PB_Any, 0, GadgetY(Gadget) + GadgetHeight(Gadget), PW, h, #PB_Container_Single)

x	=	#X	:	y	=	(h - #GH) / 2

x	+	Gadget_Ideal(#G_IsShadow,	#PB_GadgetType_CheckBox, x, y+3, "Shadow:")		:	SpinGadget(#G_DefShadow,		x, y, #SW+2, #GH, 1, 100, #PB_Spin_Numeric)		:	x	+	GadgetWidth(#G_DefShadow)	+	#XW
x	+	Gadget_Ideal(#G_IsShadowX,	#PB_GadgetType_CheckBox, x, y+3, "XPos:")	+	2	:	SpinGadget(#G_DefShadowX,		x, y, #SW, #GH, -100, 100, #PB_Spin_Numeric)		:	x	+	#SW	+	#XW
x	+	Gadget_Ideal(#G_IsShadowY,	#PB_GadgetType_CheckBox, x, y+3, "YPos:")			:	SpinGadget(#G_DefShadowY,		x, y, #SW+14, #GH, -100, 100, #PB_Spin_Numeric)	:	x	+	GadgetWidth(#G_DefShadowY)	+	#XW
x	+	Gadget_Ideal(#G_TxtLumen,	#PB_GadgetType_Text,		 x, y+3, "Lumen:")+	2	:	SpinGadget(#G_DefShadowLumen,	x, y, PW - (x + 2 + #X), #GH, 1, 100, #PB_Spin_Numeric)

CloseGadgetList()

; ----------------------------------------------------------------------------------------------------------

Gadget	=	ContainerGadget(#PB_Any, 0, GadgetY(Gadget) + GadgetHeight(Gadget), PW, PH - GadgetY(Gadget) - GadgetHeight(Gadget), #PB_Container_Single)

x	=	#X	:	y	=	(GadgetHeight(Gadget) - #GH) / 2

x	+	Gadget_Ideal(#G_IsGhost,	#PB_GadgetType_CheckBox, x, y+3, "Ghost:")	:	SpinGadget(#G_DefGhost,	x, y, #SW+14, #GH, 1, 100, #PB_Spin_Numeric)	:	x	+	GadgetWidth(#G_DefGhost)	+	#XW
x	+	Gadget_Ideal(#G_IsGhostC,	#PB_GadgetType_CheckBox, x, y+3, "Fade by contour")	+	#XW	+	5
x	+	Gadget_Ideal(#G_IsGhostL,	#PB_GadgetType_CheckBox, x, y+3, "Left")	+	#XW	+	4	+	11
x	+	Gadget_Ideal(#G_IsGhostR,	#PB_GadgetType_CheckBox, x, y+3, "Right")	+	#XW	+	4	+	12
x	+	Gadget_Ideal(#G_IsGhostT,	#PB_GadgetType_CheckBox, x, y+3, "Top")	+	#XW	+	4	+	10
x	+	Gadget_Ideal(#G_IsGhostB,	#PB_GadgetType_CheckBox, x, y+3, "Buttom")

CloseGadgetList()

;}
; ********************************************************************
;{ PANEL: COLOR }
AddGadgetItem(#G_PANEL, #Panel_Color, #Panel_Color$)

h	=	PH	/	4	; height of container

Gadget	=	ContainerGadget(#PB_Any, 0, 0, PW/2-20, h, #PB_Container_Single)

x	=	#X	:	y	=	(h - #GH) / 2

x	+	Gadget_Ideal(#G_IsEncode,	#PB_GadgetType_CheckBox, x, y+3, "Depth:")	:	ComboBoxGadget(#G_DefEncodeMode,	x, y, #SW, #GH)	:	x	+	#SW	+	#XW	:	x	+	Gadget_Ideal(#G_IsFloyd, #PB_GadgetType_CheckBox, x, y+3, "Floyd-Steinberg")	+	#XW	*	2

CloseGadgetList()

; ----------------------------------------------------------------------------------------------------------

Gadget	=	ContainerGadget(#PB_Any, GadgetWidth(Gadget), 0, PW-GadgetWidth(Gadget), h, #PB_Container_Single)

x	=	#X	+	2	:	y	=	(h - #GH) / 2
x	+	Gadget_Ideal(#G_IsShift,	#PB_GadgetType_CheckBox, x, y+3, "Shiftmask:")	+	2
n	=	(GadgetWidth(Gadget) - x) / 7
For	i	=	#G_IsSM6	To	#G_IsSM0	Step	-1
	ButtonGadget(i, x, y, n, #GH, "", #PB_Button_Toggle)	:	x	+	GadgetWidth(i)
Next

CloseGadgetList()

; ----------------------------------------------------------------------------------------------------------

Gadget	=	ContainerGadget(#PB_Any, 0, GadgetY(Gadget) + GadgetHeight(Gadget), PW, h, #PB_Container_Single)

x	=	#X	:	y	=	(h - #GH) / 2

x	+	Gadget_Ideal(#G_IsShine,#PB_GadgetType_CheckBox, x, y+3, "Shine:")+2	:	SpinGadget(#G_DefShine,	x, y, #SW, #GH, -100, 100, #PB_Spin_Numeric)	:	x	+	#SW	+	#XW/2	:	ComboBoxGadget(#G_DefShineMode,x, y, #SW, #GH)	:	x	+	#SW	+	#XW	; 1 - 255

x	+	Gadget_Ideal(#G_IsPale,	#PB_GadgetType_CheckBox, x, y+3, "Pale:")	+2	:	SpinGadget(#G_DefPale,	x, y, #SW, #GH, 1, 100, #PB_Spin_Numeric)	:	x	+	#SW	+	#XW/2	:	ComboBoxGadget(#G_DefPaleMode,	x, y, #SW, #GH)	:	x	+	#SW	+	#XW	; 1 - 255

x	+	Gadget_Ideal(#G_IsContrast, #PB_GadgetType_CheckBox, x, y+3, "Contrast:")	:	SpinGadget(#G_DefContrast,	x, y, PW - (x + 2 + #X), #GH, 1, 100, #PB_Spin_Numeric)	; 1 - 100%

CloseGadgetList()

; ----------------------------------------------------------------------------------------------------------

Gadget	=	ContainerGadget(#PB_Any, 0, GadgetY(Gadget) + GadgetHeight(Gadget), PW, h, #PB_Container_Single)

x	=	#X	:	y	=	(h - #GH) / 2

x	+	Gadget_Ideal(#G_IsAlpha,#PB_GadgetType_CheckBox, x, y+3, "Alpha:")	+	2	:	SpinGadget(#G_DefAlpha,	x, y, #SW, #GH, 0, 100, #PB_Spin_Numeric)	; 1 - 100%

x	=	GadgetX(#G_IsFloyd)

x	+	Gadget_Ideal(#G_IsColor,#PB_GadgetType_CheckBox, x,	y+3, "Color:")	+	1	:	CanvasGadget(#G_DefColorRGB, x, y, #SW/2-2, #GH)	:	x	+	GadgetWidth(#G_DefColorRGB)	+	1	:	SpinGadget(#G_DefColor,			x, y, #SW*0.9, #GH, 1, 100, #PB_Spin_Numeric)	:	x	+	GadgetWidth(#G_DefColor)		+	#XW	; *** Colorize ***
x	+	Gadget_Ideal(#G_IsClear,#PB_GadgetType_CheckBox, x-2,	y+3, "Clear:")	-	1	:	CanvasGadget(#G_DefClearRGB, x, y, #SW/2-2, #GH)	:	x	+	GadgetWidth(#G_DefClearRGB)	+	1	:	SpinGadget(#G_DefClearRange,	x, y, #SW*0.9, #GH, 0, 100, #PB_Spin_Numeric)	:	x	+	GadgetWidth(#G_DefClearRange)	+	#XW	; *** Clearcolor ***
x	+	Gadget_Ideal(#G_IsFilter,#PB_GadgetType_CheckBox,x-2,	y+3, "Filter:")		:	ComboBoxGadget(#G_DefFilterMode,	x, y, PW - (x + 2 + #X), #GH)	; *** Filter ***

CloseGadgetList()

; ----------------------------------------------------------------------------------------------------------

Gadget	=	ContainerGadget(#PB_Any, 0, GadgetY(Gadget) + GadgetHeight(Gadget), PW, PH - GadgetY(Gadget) - GadgetHeight(Gadget), #PB_Container_Single)

x	=	#X	:	y	=	(GadgetHeight(Gadget) - #GH) / 2

x	+	Gadget_Ideal(#G_IsGrey,		#PB_GadgetType_CheckBox, x, y+3, "Grey:")		:	ComboBoxGadget(#G_DefGreyMode,	GadgetX(#G_DefEncodeMode), y, #SW, #GH)

x	=	GadgetX(#G_IsFloyd)
x	+	Gadget_Ideal(#G_IsInvert,	#PB_GadgetType_CheckBox, x, y+3, "Invert:")	:	ComboBoxGadget(#G_DefInvertMode,	x, y, #SW, #GH)	:	x	+	#SW	+	#XW
x	+	Gadget_Ideal(#G_IsFalse,	#PB_GadgetType_CheckBox, x, y+3, "False:")	:	ComboBoxGadget(#G_DefFalseMode,	x, y, #SW, #GH)	:	x	+	#SW	+	#XW
x	+	Gadget_Ideal(#G_IsSwap,		#PB_GadgetType_CheckBox, x, y+3, "Swap:")		:	ComboBoxGadget(#G_DefSwapMode,	x, y, PW - x - #X - 2, #GH)

CloseGadgetList()

AddGadgetItem(#G_DefEncodeMode, -1, "1")
AddGadgetItem(#G_DefEncodeMode, -1, "2")
AddGadgetItem(#G_DefEncodeMode, -1, "4")
AddGadgetItem(#G_DefEncodeMode, -1, "8")
AddGadgetItem(#G_DefEncodeMode, -1, "Brute")

AddGadgetItem(#G_DefGreyMode, -1, "RGB")
AddGadgetItem(#G_DefGreyMode, -1, "Red")
AddGadgetItem(#G_DefGreyMode, -1, "Green")
AddGadgetItem(#G_DefGreyMode, -1, "Blue")

AddGadgetItem(#G_DefInvertMode, -1, "RGB")
AddGadgetItem(#G_DefInvertMode, -1, "Red")
AddGadgetItem(#G_DefInvertMode, -1, "Green")
AddGadgetItem(#G_DefInvertMode, -1, "Blue")

AddGadgetItem(#G_DefFalseMode, -1, "RGB")
AddGadgetItem(#G_DefFalseMode, -1, "RBG")
AddGadgetItem(#G_DefFalseMode, -1, "GRB")
AddGadgetItem(#G_DefFalseMode, -1, "GBR")
AddGadgetItem(#G_DefFalseMode, -1, "BGR")
AddGadgetItem(#G_DefFalseMode, -1, "BRG")

AddGadgetItem(#G_DefShineMode, -1, "RGB")
AddGadgetItem(#G_DefShineMode, -1, "Red")
AddGadgetItem(#G_DefShineMode, -1, "Green")
AddGadgetItem(#G_DefShineMode, -1, "Blue")

AddGadgetItem(#G_DefPaleMode, -1, "RGB")
AddGadgetItem(#G_DefPaleMode, -1, "Red")
AddGadgetItem(#G_DefPaleMode, -1, "Green")
AddGadgetItem(#G_DefPaleMode, -1, "Blue")

AddGadgetItem(#G_DefSwapMode, -1, "R ⮀ B")
AddGadgetItem(#G_DefSwapMode, -1, "G ⮀ R")
AddGadgetItem(#G_DefSwapMode, -1, "B ⮀ G")

AddGadgetItem(#G_DefFilterMode, -1, "Red")
AddGadgetItem(#G_DefFilterMode, -1, "Green")
AddGadgetItem(#G_DefFilterMode, -1, "Blue")

;}
; ********************************************************************
;{ PANEL: ANIM / FRAMES }
AddGadgetItem(#G_PANEL, #Panel_Anim, #Panel_Anim$)

h	=	#GH + 2 * #Y + 29

Gadget	=	ContainerGadget(#PB_Any, 0, 0, PW, h * 0.60, #PB_Container_Single)

x	=	#X	:	y	=	(GadgetHeight(Gadget) - #GH - 2) / 2

x	+	Gadget_Ideal(#G_IsAnimFrame,	#PB_GadgetType_CheckBox, x, y+3, "Frame:")	:	SpinGadget(#G_DefAnimFrame,x, y, #SW, #GH,	 1, 9999, #PB_Spin_Numeric)	:	x	+	#SW	+	#XW	-	2
x	+	Gadget_Ideal(#G_IsAnimDelay,	#PB_GadgetType_CheckBox, x, y+3, "Delay:")	:	SpinGadget(#G_DefAnimDelay,x, y, #SW, #GH,-1000, 1000, #PB_Spin_Numeric)	:	x	+	#SW	+	#XW	-	2
x	+	Gadget_Ideal(#G_IsAnimStart,	#PB_GadgetType_CheckBox, x, y+3, "Start:")	:	SpinGadget(#G_DefAnimStart,x, y, #SW, #GH,	 0, 1000, #PB_Spin_Numeric)	:	x	+	#SW	+	#XW	-	2
x	+	Gadget_Ideal(#G_IsAnimNumb,	#PB_GadgetType_CheckBox, x, y+3, "Number:")	:	SpinGadget(#G_DefAnimNumb,	x, y, #SW, #GH,	 0, 1000, #PB_Spin_Numeric)	:	x	+	#SW	+	#XW	-	2	;PW - (x + #X)
x	+	Gadget_Ideal(#G_IsAnimLoop,	#PB_GadgetType_CheckBox, x, y+3, "Loop")

CloseGadgetList()

Gadget	=	ContainerGadget(#PB_Any, 0, GadgetHeight(Gadget), PW, PH - GadgetY(Gadget) - GadgetHeight(Gadget), #PB_Container_Single)

x	=	#X	:	y	=	#Y

ButtonGadget(#G_FrameShow,		#X,y, #GW, #GH, #C_LOOK$,	#PB_Button_Toggle)	:	x	+	#GW	+	2	:	SpinGadget(#G_FrameID,	x, y, #SW - 2, #GH, 1, 9999, #PB_Spin_Numeric)

x	=	#X	:	y	+	#GH	+	8

ButtonGadget(#G_FramePreview,	x, y, #GW, #GH, #C_SHEET$,	#PB_Button_Toggle)	:	x	+	#GW	+	2	:	SpinGadget(#G_FrameX, x, y, #SW - 2, #GH, 1, 128, #PB_Spin_Numeric)

x	=	#X	:	y	+	GadgetHeight(#G_FrameShow)	+	2

ButtonGadget(#G_FrameSize,	x,	y,	#GW, #GH, "")	:	x	+	#GW	:	ButtonGadget(#G_FrameBorder,	x,	y,	#GW, #GH, #C_FRAME$, #PB_Button_Toggle)	:	x	+	#GW	:	ButtonGadget(#G_FrameNumber,	x,	y,	#GW, #GH, #C_NUMBER$, #PB_Button_Toggle)

y	+	GadgetHeight(#G_FrameSize)	+	#Y

x	=	#X	:	y	=	((GadgetHeight(Gadget)	-	2	*	#Y)	/	#S_RAS)	*	#S_RAS

ButtonGadget(#G_FrameCopy, x, y - #GH + 7, #GW, #GH, #C_COPY$)					:	x	+	#GW
ButtonGadget(#G_FrameSave, x, GadgetY(#G_FrameCopy), #GW, #GH, #C_SAVE$)	:	x	+	#GW
ButtonGadget(#G_FrameClear,x, GadgetY(#G_FrameCopy), #GW, #GH, #C_DELETE$)

w	=	((PW	-	(2 * #X	+	2 * #GW))	/	#S_RAS)	*	#S_RAS
ScrollAreaGadget(#G_FrameAera, PW - #X - w - 2+#GW, (PH - y) / 2 - 20, ((w-#GW)/#S_RAS)*#S_RAS+2, y + 2, w + 2, y, 8, #PB_ScrollArea_Center|#PB_ScrollArea_BorderLess|#PB_ScrollArea_Single)
CanvasGadget(#G_FrameImage, 0, 0, GetGadgetAttribute(#G_FrameAera, #PB_ScrollArea_InnerWidth), GetGadgetAttribute(#G_FrameAera, #PB_ScrollArea_InnerHeight))
CloseGadgetList()	; scrollarea

CloseGadgetList()
;}
; ********************************************************************
;{ PANEL: PASSWORD }
AddGadgetItem(#G_PANEL, #Panel_Password, #Panel_Password$)

h	=	PH	/	2	+	16

Gadget	=	ContainerGadget(#PB_Any, 0, 0, PW, h, #PB_Container_Single)

x	=	#X	:	y	=	(h - 2 * #GH - 2 * #Y) / 2

x	+	Gadget_Ideal(#G_IsPass, #PB_GadgetType_CheckBox, x, y + 3, "Password:")
StringGadget(#G_Password, x, y, PW - x - #X - #GW, #GH, #Null$, #PB_String_Password)	:	x	+	GadgetWidth(#G_Password)

ButtonGadget(#G_PassClear, x, y, #GW, #GH, #C_DELETE$)

y	+	#GH	+	2 * #Y	:	w	=	PW	/	3	-	2	*	#X
ButtonGadget(#G_PassEncrypt,	#X,				y, w, #GH, #C_LOCK$ + " Encrypt selected image")
ButtonGadget(#G_PassDecrypt,	(PW - w) / 2,	y, w, #GH, #C_KEY$  + " Decrypt selected image")
ButtonGadget(#G_PassClip,		PW - w - #X,	y, w, #GH, #C_CLIP$ + " Encrypt clipboard image")

TextGadget(#G_PassInfo, #X, h - #GH, PW - 2 * #X, #GH, #Null$, #PB_Text_Center)

CloseGadgetList()

h	=	PH	-	GadgetHeight(Gadget)

Gadget	=	ContainerGadget(#PB_Any, 0, GadgetHeight(Gadget), PW, h, #PB_Container_Single)

x	=	#X	:	y	=	(h - 2 * 24) / 2	-	4

Gadget_Ideal(#G_IsPWFreeAuto,	#PB_GadgetType_CheckBox, x, y, "Free password when autostop imagedisplay")	:	y	+	24
Gadget_Ideal(#G_IsPWSaveJPG,	#PB_GadgetType_CheckBox, x, y, "Save password-protected image in JPG format" + #LF$ + "(Default PNG + Transparency)")

x	=	PW	/	2	+	10	:	y	=	GadgetY(#G_IsPWFreeAuto)

Gadget_Ideal(#G_IsPWTime,		#PB_GadgetType_CheckBox, x, y, "Password expiration time after " +  Str(#MAX_PWTIME / 3600) + "h of last use")	:	y	+	31
Gadget_Ideal(#G_IsPWRestore,	#PB_GadgetType_CheckBox, x, y, "")	:	x	+	GadgetWidth(#G_IsPWRestore)	+	3
TextGadget(#G_PWRestoreText,	x, y-6, 132, 28, "Restore current password" + #LF$ + "(Not recommended)", #SS_NOTIFY)

CloseGadgetList()
;}
; ********************************************************************
;{ PANEL: KEYS }
AddGadgetItem(#G_PANEL, #Panel_Keys, #Panel_Keys$)

;Gadget	=	ContainerGadget(#PB_Any, 0, 0, PW, PH, #PB_Container_Single)

ListIconGadget(#G_KeyList, 0, 0, PW, PH, "Key", 0, #PB_ListIcon_GridLines|#PB_ListIcon_FullRowSelect|#PB_ListIcon_AlwaysShowSelection)

i		=	#G_KeyList
*hG	=	GadgetID(i)
SetWindowLongPtr_(*hG, #GWL_EXSTYLE, 0)
SetWindowPos_(*hG, 0, GadgetX(i), GadgetY(i), GadgetWidth(i), GadgetHeight(i), #SWP_FRAMECHANGED)

AddGadgetColumn(#G_KeyList, 1, "Info",	0)
;SetWindowTheme_(GadgetID(#G_KeyList), @"explorer", 0)
AddGadgetItem(#G_KeyList, -1, ~"[+]\nIncrease the image aspect ratio by +1% (max. " + Str(RS_Image\MaxWidth) + " x " + Str(RS_Image\MaxHeight) + ")")
AddGadgetItem(#G_KeyList, -1, ~"[-]\nDecrease the image aspect ratio by -1% (min. " + Str(RS_Image\MinWidth) + " x " + Str(RS_Image\MinHeight) + ")")
AddGadgetItem(#G_KeyList, -1, ~"[A]\nIncrease the image transparency by +8 (0 .. 255)")
AddGadgetItem(#G_KeyList, -1, ~"[ALT]+[LMB]\nChange the image size in the direction of movement")
AddGadgetItem(#G_KeyList, -1, ~"[B]\nDecrease the image transparency by -8 (0 .. 255)")
AddGadgetItem(#G_KeyList, -1, ~"[C]\nCopy the image with current settings to the clipboard")
AddGadgetItem(#G_KeyList, -1, ~"[CSR DOWN]\nIncrease the vertical image size +5%")
AddGadgetItem(#G_KeyList, -1, ~"[CSR LEFT]\nDecrease the horizontal image size -5%")
AddGadgetItem(#G_KeyList, -1, ~"[CSR RIGHT]\nIncrease the horizontal image size +5%")
AddGadgetItem(#G_KeyList, -1, ~"[CSR UP]\nDecrease the vertical image size -5%")
AddGadgetItem(#G_KeyList, -1, ~"[F]\nAdd the image with current settings to the favorites list")
AddGadgetItem(#G_KeyList, -1, ~"[F11]\nAll settings on")
AddGadgetItem(#G_KeyList, -1, ~"[F12]\nAll settings off")
AddGadgetItem(#G_KeyList, -1, ~"[G]\nImage colours in grey scale on / off")
AddGadgetItem(#G_KeyList, -1, ~"[H]\nFlip image horizontal")
AddGadgetItem(#G_KeyList, -1, ~"[L]\nRotate the image -1° to the left")
AddGadgetItem(#G_KeyList, -1, ~"[LMB]\nMove the displayed image")
AddGadgetItem(#G_KeyList, -1, ~"[M]\nStart / Stop to ping-pong a GIF animation")
AddGadgetItem(#G_KeyList, -1, ~"[MOUSEWHEEL]\nIncrease / decrease the image aspect ratio by ±3%")
AddGadgetItem(#G_KeyList, -1, ~"[O]\nSelect and set a transparent color for the image display")
AddGadgetItem(#G_KeyList, -1, ~"[P]\nUn/Pause a GIF animation")
AddGadgetItem(#G_KeyList, -1, ~"[Q]\nExits the image display and returns to the main program")
AddGadgetItem(#G_KeyList, -1, ~"[R]\nRotate the image +1° to the right")
AddGadgetItem(#G_KeyList, -1, ~"[RETURN]\nSet the image display back to the default settings")
AddGadgetItem(#G_KeyList, -1, ~"[RMB]\nOpen the popup menu")
AddGadgetItem(#G_KeyList, -1, ~"[S]\nSave the displayed image as BMP / JPG / PNG (32-bit with alpha)")
AddGadgetItem(#G_KeyList, -1, ~"[T]\nTime limit until the image display ends on / off")
AddGadgetItem(#G_KeyList, -1, ~"[V]\nFlip image vertical")

For	i	=	0	To	CountGadgetItems(#G_KeyList)	-	1	Step	2
	SetGadgetItemColor(#G_KeyList, i, #PB_Gadget_BackColor, #RGB_LIST)
Next

SetGadgetItemColor(#G_KeyList, #PB_All, #PB_Gadget_BackColor,	 #Black,	0)
SetGadgetItemColor(#G_KeyList, #PB_All, #PB_Gadget_FrontColor,	 #White,	0)

Align\mask	=	#LVCF_FMT
Align\fmt	=	#LVCFMT_CENTER
SendMessage_(*hG, #LVM_SETCOLUMN, 0, @Align)
;SetGadgetItemAttribute(#G_KeyList, #PB_All, #PB_ListIcon_ColumnAlignment, #PB_ListIcon_Center, 0)

SendMessage_(*hG, #LVM_SETCOLUMNWIDTH, 0, #LVSCW_AUTOSIZE_USEHEADER)
SendMessage_(*hG, #LVM_SETCOLUMNWIDTH, 1, #LVSCW_AUTOSIZE_USEHEADER)

;EnableWindow_(SendMessage_(*hG, #LVM_GETHEADER, #Null, #Null), 0)

;CloseGadgetList()

;}
; ********************************************************************
;{ PANEL: FORMATS }
AddGadgetItem(#G_PANEL, #Panel_Formats, #Panel_Formats$)

;Gadget	=	ContainerGadget(#PB_Any, 0, 0, PW, PH, #PB_Container_Single)

ListIconGadget(#G_FmtList, 0, 0, PW, PH, "Extension", 0, #PB_ListIcon_GridLines|#PB_ListIcon_FullRowSelect|#PB_ListIcon_AlwaysShowSelection)

*hG	=	GadgetID(#G_FmtList)
SetWindowLongPtr_(*hG, #GWL_EXSTYLE, 0)
SetWindowPos_(*hG, 0, GadgetX(#G_FmtList), GadgetY(#G_FmtList), GadgetWidth(#G_FmtList), GadgetHeight(#G_FmtList), #SWP_FRAMECHANGED)

AddGadgetColumn(#G_FmtList, 1, "Format",	0)
;SetWindowTheme_(GadgetID(#G_FmtList), @"explorer", 0)
AddGadgetItem(#G_FmtList, -1, "Load Image")
AddGadgetItem(#G_FmtList, -1, ~"BMP/DIP/RLE\nWindows Bitmap")
AddGadgetItem(#G_FmtList, -1, ~"GIF\nGraphics Interchange Format")
AddGadgetItem(#G_FmtList, -1, ~"ICO\nWindows Icon")
AddGadgetItem(#G_FmtList, -1, ~"IFF/LBM/IBM/ANIM\nAmiga Interchange File Format")
AddGadgetItem(#G_FmtList, -1, ~"JP2/J2K/JPF/JPG2/JPX\nJPEG 2000 Format")
AddGadgetItem(#G_FmtList, -1, ~"JPG/JPEG/JPE\nJoint Photographic Experts Group")
AddGadgetItem(#G_FmtList, -1, ~"JPM/MJP/MJP2\nJPEG 2000 Multi Layer Format")
AddGadgetItem(#G_FmtList, -1, ~"PNG/APNG\nPortable Network Graphics (no anim)")
AddGadgetItem(#G_FmtList, -1, ~"TGA\nTruevision Targa")
AddGadgetItem(#G_FmtList, -1, ~"TIF/TIFF\nTagged Image File Format")
AddGadgetItem(#G_FmtList, -1, ~"WMF/EMF\nWindows Metafiles")

AddGadgetItem(#G_FmtList, -1, "Load Packed Data")
AddGadgetItem(#G_FmtList, -1, ~"ABK\nAmiga AmosBank (PPBk)")
AddGadgetItem(#G_FmtList, -1, ~"BZ/BLZ\nBriefLZ")
AddGadgetItem(#G_FmtList, -1, ~"BZ2\nBZip2")
CompilerIf	#PB_Compiler_32Bit
	AddGadgetItem(#G_FmtList, -1, ~"JC1\nJCalG1 r5.xx LZSS (x86)")
CompilerEndIf
AddGadgetItem(#G_FmtList, -1, ~"PP/PP11/PP20\nAmiga PowerPacker")
AddGadgetItem(#G_FmtList, -1, ~"ICE\nAtari Ice2.4 / Atomik 3.5")
AddGadgetItem(#G_FmtList, -1, ~"IM/IMP\nAmiga FileImploder")
AddGadgetItem(#G_FmtList, -1, ~"LZMA\n7z")
AddGadgetItem(#G_FmtList, -1, ~"XPK\nAmiga eXtended PacKed (SQSH,GZIP,IMPL,BZP2,PWPK)")
AddGadgetItem(#G_FmtList, -1, ~"XUP\neXtended UPacked Dataformat (aPLIB,GZIP...)")

AddGadgetItem(#G_FmtList, -1, "Load Encrypted")
AddGadgetItem(#G_FmtList, -1, ~"XOR\nAlPha2 EnCrypted Dataformat")

AddGadgetItem(#G_FmtList, -1, "Save Image")
AddGadgetItem(#G_FmtList, -1, ~"BMP\nWindows Bitmap")
AddGadgetItem(#G_FmtList, -1, ~"PNG\nGraphics Interchange Format")
AddGadgetItem(#G_FmtList, -1, ~"JPG\nJoint Photographic Experts Group")

For	i	=	0	To	CountGadgetItems(#G_FmtList)	-	1	;	Step	2
	If	i	&	1;	=	0
		SetGadgetItemColor(#G_FmtList, i, #PB_Gadget_BackColor, #RGB_LIST)
	EndIf
	If	GetGadgetItemText(#G_FmtList, i, 1)	=	""
		SetGadgetItemColor(#G_FmtList, i, #PB_Gadget_BackColor,	#Black)
		SetGadgetItemColor(#G_FmtList, i, #PB_Gadget_FrontColor,	#White)
	EndIf
Next

SendMessage_(*hG, #LVM_SETCOLUMNWIDTH, 0, #LVSCW_AUTOSIZE_USEHEADER)
SendMessage_(*hG, #LVM_SETCOLUMNWIDTH, 1, #LVSCW_AUTOSIZE_USEHEADER)

;EnableWindow_(SendMessage_(*hG, #LVM_GETHEADER, #Null, #Null), 0)

;CloseGadgetList()

;}
; ********************************************************************
;{ PANEL: PREFS }
AddGadgetItem(#G_PANEL, #Panel_Prefs, #Panel_Prefs$)

ListIconGadget(#G_PrefsList, 0, 0, PW, PH - #GH - 4 * #Y + 2, "±", 0, #PB_ListIcon_CheckBoxes|#PB_ListIcon_GridLines|#PB_ListIcon_FullRowSelect|#PB_ListIcon_AlwaysShowSelection)

i		=	#G_PrefsList
*hG	=	GadgetID(i)
SetWindowLongPtr_(*hG, #GWL_EXSTYLE, 0)
SetWindowPos_(*hG, 0, GadgetX(i), GadgetY(i), GadgetWidth(i), GadgetHeight(i), #SWP_FRAMECHANGED)

AddGadgetColumn(#G_PrefsList, 1, "Setup",	0)
AddGadgetColumn(#G_PrefsList, 2, "Hint",	0)
For	i	=	0	To	#PL_SAVE
	AddGadgetItem(#G_PrefsList, -1, #Null$)
	If	i	&	1	=	0
		SetGadgetItemColor(#G_PrefsList, i, #PB_Gadget_BackColor, #RGB_LIST)
	EndIf
Next
;SetWindowTheme_(GadgetID(#G_PrefsList), @"explorer", 0)
SetGadgetItemText(#G_PrefsList, #PL_ALIAS,	~"\nDark antialiasing of the alpha-channel\nOptimize the transparency")
SetGadgetItemText(#G_PrefsList, #PL_ALPHA,	~"\nRemove alpha-channel\nFull transparency will be reserved")
SetGadgetItemText(#G_PrefsList, #PL_AUTO,		~"\nShow image when select by filerequester")
SetGadgetItemText(#G_PrefsList, #PL_BLINK,	~"\nMakes the image flash on first display\n8×")
SetGadgetItemText(#G_PrefsList, #PL_CLOSE,	~"\nStop displaying images after time limit\n" + Str(#T_CLOSE / 60) + " minutes")
SetGadgetItemText(#G_PrefsList, #PL_ESC,		~"\nAlso use the [ESC] key to end the image display\n[Q] Exit")
SetGadgetItemText(#G_PrefsList, #PL_TOP,		~"\nMakes the program-window stay on top")
SetGadgetItemText(#G_PrefsList, #PL_HIDE,		~"\nHide program-window while displaying image")
SetGadgetItemText(#G_PrefsList, #PL_INFO,		~"\nShow short info of functions when mouseover")
SetGadgetItemText(#G_PrefsList, #PL_LIMIT,	~"\nLimit image size to the desktop size\n" + Str(GetSystemMetrics_(#SM_CXMAXIMIZED)) + " × " + Str(GetSystemMetrics_(#SM_CYMAXIMIZED)))
; SetGadgetItemText(#G_PrefsList, #PL_PWFREE,	~"\nFree password when autostop imagedisplay")
; SetGadgetItemText(#G_PrefsList, #PL_PWTIME,	~"\nPassword expiration time\nAfter " +  Str(#MAX_PWTIME / 3600) + "h of last use")
; SetGadgetItemText(#G_PrefsList, #PL_PWJPEG,	~"\nSave password-protected image in JPG format\nDefault PNG + Transparency")
; SetGadgetItemText(#G_PrefsList, #PL_PWSAVE,	~"\nRestore current password\nNot recommended")
SetGadgetItemText(#G_PrefsList, #PL_POS,		~"\nRestore program-positionon")
SetGadgetItemText(#G_PrefsList, #PL_RAW,		~"\nResize images in RAW-Mode")
SetGadgetItemText(#G_PrefsList, #PL_SHADOW,	~"\nPreserve image shadows\nOnly grey shadows")
SetGadgetItemText(#G_PrefsList, #PL_RECENT,	~"\nRestore recent files\nRecommended")
SetGadgetItemText(#G_PrefsList, #PL_EXIST,	~"\nCheck if recent files or top-files exist\nNeeds a restart, checks not for netfiles")
SetGadgetItemText(#G_PrefsList, #PL_CLEAR,	~"\nClear clipboard on exit")
SetGadgetItemText(#G_PrefsList, #PL_SAVE,		~"\nSave preferences on exit\nRecommended")

SendMessage_(*hG, #LVM_SETCOLUMNWIDTH, 0, #LVSCW_AUTOSIZE_USEHEADER)
SendMessage_(*hG, #LVM_SETCOLUMNWIDTH, 1, #LVSCW_AUTOSIZE_USEHEADER)
SendMessage_(*hG, #LVM_SETCOLUMNWIDTH, 2, #LVSCW_AUTOSIZE_USEHEADER)

;EnableWindow_(SendMessage_(*hG,#LVM_GETHEADER, #Null, #Null), 0)
;SetGadgetItemColor(#G_PrefsList, #PL_PWSAVE, #PB_Gadget_FrontColor, #RGB_ALERT, 2)

y	=	PH	-	((PH - GadgetHeight(#G_PrefsList))	-	#GH)	*	2	-	1
w	=	PW	/	3	-	2	*	#X

ButtonGadget(#G_PrefsSave,		#X,				y,	w, #GH, "Save Preferences")
ButtonGadget(#G_PrefsLoad,		(PW - w) / 2,	y,	w, #GH, "Load Preferences")
ButtonGadget(#G_PrefsDefault,	PW - w - #X,	y,	w, #GH, "Default")

;}
; ********************************************************************
;{ PANEL: ABOUT }
AddGadgetItem(#G_PANEL, #Panel_About, #Panel_About$)

t$	=	PeekS(?t_About, ?e_About - ?t_About, #PB_Ascii)
t$	=	ReplaceString(t$, "#VER",	#ID_TITLE$)
t$	=	ReplaceString(t$, "#PBV",	StrF(#PB_Compiler_Version * 0.01, 2) + #XP$)
t$	=	ReplaceString(t$, "#DATE",	FormatDate("%dd-%mm-%yyyy %hh:%ii:%ss", #PB_Compiler_Date))
t$	=	ReplaceString(t$, "#MODULE",	GDIP::#ID_NAME$	+	"\line "	+
  	 	                            	IFF::#ID_NAME$		+	"\Line "	+
  	 	                            	Tools::#ID_NAME$	+	"\Line "	+
  	 	                            	XorCrypt::#ID_NAME$)

*hG	=	EditorGadget(#G_AboutInfo, 0, 0, PW, PH, #PB_Editor_ReadOnly)
;SetWindowTheme_(*hG, @"", @"")
;SetWindowLongPtr_(*hG, #GWL_EXSTYLE, 0)
;SetWindowPos_(*hG, 0, 0, 0, 0, 0, #SWP_NOMOVE|#SWP_NOSIZE|#SWP_FRAMECHANGED)
SendMessage_(*hG, #EM_SETTEXTMODE, #TM_RICHTEXT, 0)
SetGadgetText(#G_AboutInfo, t$)
;}
;*********************************************************************

Frame_Clear()

CloseGadgetList()

Gadget_ColorType(#PB_GadgetType_Spin,	#RGB_EDIT)
Gadget_ColorType(#PB_GadgetType_String,#RGB_EDIT)

;*********************************************************************
;{ Popup Menus }
If	CreatePopupMenu(#MNU_SHOW)
	OpenSubMenu("Size [ALT + LMB]")
	MenuItem(#M_SizeH1,	"+1%"	+	#TAB$	+	"[+]")
	MenuItem(#M_SizeH2,	"+10%")
	MenuItem(#M_SizeH3,	"+25%")
	MenuItem(#M_SizeH4,	"+50%")
	MenuItem(#M_SizeH5,	"+75%")
	MenuItem(#M_SizeH6,	"+100%")
	MenuBar()	; --------------------------------
	MenuItem(#M_Size0,	"Reset")
	MenuBar()	; --------------------------------
	MenuItem(#M_SizeL6,	"-100%")
	MenuItem(#M_SizeL5,	"-75%")
	MenuItem(#M_SizeL4,	"-50%")
	MenuItem(#M_SizeL3,	"-25%")
	MenuItem(#M_SizeL2,	"-10%")
	MenuItem(#M_SizeL1,	"-1%"	+	#TAB$	+	"[-]")
	CloseSubMenu()
	MenuBar()	; --------------------------------
	MenuItem(#M_FlipH, "Flip horizontal"+	#TAB$	+	"[H]")
	MenuItem(#M_FlipV, "Flip vertical"	+	#TAB$	+	"[V]")
	MenuBar()	; --------------------------------
	OpenSubMenu("Rotate")
	MenuItem(#M_AngleH1,	"+1°"	+	#TAB$	+	"[R]")
	MenuItem(#M_AngleH2,	"+5°")
	MenuItem(#M_AngleH3,	"+10°")
	MenuItem(#M_AngleH4,	"+20°")
	MenuItem(#M_AngleH5,	"+45°")
	MenuItem(#M_AngleH6,	"+90°")
	MenuBar()	; --------------------------------
	MenuItem(#M_Angle0,	"Reset")
	MenuBar()	; --------------------------------
	MenuItem(#M_AngleL6,	"-90°")
	MenuItem(#M_AngleL5,	"-45°")
	MenuItem(#M_AngleL4,	"-20°")
	MenuItem(#M_AngleL3,	"-10°")
	MenuItem(#M_AngleL2,	"-5°")
	MenuItem(#M_AngleL1,	"-1°"	+	#TAB$	+	"[L]")
	CloseSubMenu()
	MenuBar()	; --------------------------------
	OpenSubMenu("Color")
	OpenSubMenu("Alpha")
	MenuItem(#M_AlphaH1,	"+1%"	+	#TAB$	+	"[A]")
	MenuItem(#M_AlphaH2,	"+10%")
	MenuItem(#M_AlphaH3,	"+25%")
	MenuBar()	; --------------------------------
	MenuItem(#M_Alpha0,	"Reset")
	MenuBar()	; --------------------------------
	MenuItem(#M_AlphaL3,	"-25%")
	MenuItem(#M_AlphaL2,	"-10%")
	MenuItem(#M_AlphaL1,	"-1%"	+	#TAB$	+	"[B]")
	CloseSubMenu()
	MenuItem(#M_Gray,		"Gray"	+	#TAB$	+	"[G]")
	MenuItem(#M_Clear,	"Clear"	+	#TAB$	+	"[O]")
	CloseSubMenu()
	MenuBar()	; --------------------------------
	OpenSubMenu("File")
	MenuItem(#M_Top,		#C_STAR$	+	" Add to favorites"	+	#TAB$	+	"[F]")
	MenuItem(#M_Copy,		#C_COPY$	+	" Copy to clipboard"	+	#TAB$	+	"[C]")
	MenuItem(#M_SavePNG,	#C_SAVE$	+	" Save as PNG/JPG/BMP"+	#TAB$	+	"[S]")
	CloseSubMenu()
	MenuBar()	; --------------------------------
	MenuItem(#M_Reset,	"Reset to setup"	+	#TAB$	+	"[Return]")
	MenuBar()	; --------------------------------
	MenuItem(#M_Time,		"")	:	Menu_TimerOff(#MNU_SHOW)
	MenuItem(#M_Quit,		"Quit"		+	#TAB$	+	"[Q]")
EndIf

; *** Menu for GIF Anim! ***
If	CreatePopupMenu(#MNU_ANIM)
	OpenSubMenu("Size [ALT + LMB]")
	MenuItem(#M_SizeH1,	"+1%"	+	#TAB$	+	"[+]")
	MenuItem(#M_SizeH2,	"+10%")
	MenuItem(#M_SizeH3,	"+25%")
	MenuItem(#M_SizeH4,	"+50%")
	MenuItem(#M_SizeH5,	"+75%")
	MenuItem(#M_SizeH6,	"+100%")
	MenuBar()	; --------------------------------
	MenuItem(#M_Size0,	"Reset")
	MenuBar()	; --------------------------------
	MenuItem(#M_SizeL6,	"-100%")
	MenuItem(#M_SizeL5,	"-75%")
	MenuItem(#M_SizeL4,	"-50%")
	MenuItem(#M_SizeL3,	"-25%")
	MenuItem(#M_SizeL2,	"-10%")
	MenuItem(#M_SizeL1,	"-1%"	+	#TAB$	+	"[-]")
	CloseSubMenu()
	MenuBar()	; --------------------------------
	MenuItem(#M_FlipH, "Flip horizontal"+	#TAB$	+	"[H]")
	MenuItem(#M_FlipV, "Flip vertical"	+	#TAB$	+	"[V]")
	MenuBar()	; --------------------------------
	MenuItem(#M_PingPong,"Ping-Pong"			+	#TAB$	+	"[M]")
	MenuItem(#M_Pause,	"Pause Animation"	+	#TAB$	+	"[P]")
	MenuBar()	; --------------------------------
	OpenSubMenu("File")
	MenuItem(#M_Top,		#C_STAR$	+	" Add to favorites"				+	#TAB$	+	"[F]")
	MenuItem(#M_Copy,		#C_COPY$	+	" Copy frame to clipboard"		+	#TAB$	+	"[C]")
	MenuItem(#M_SavePNG,	#C_SAVE$	+	" Save frame as PNG/JPG/BMP"	+	#TAB$	+	"[S]")
	CloseSubMenu()
	MenuBar()	; --------------------------------
	MenuItem(#M_Reset,	"Reset to setup"	+	#TAB$	+	"[Return]")
	MenuBar()	; --------------------------------
	MenuItem(#M_Time,		"")	:	Menu_TimerOff(#MNU_ANIM)
	MenuItem(#M_Quit,		"Quit"		+	#TAB$	+	"[Q]")
EndIf

; *** Size-Menu for Anim-Frame-Preview! ***
If	CreatePopupMenu(#MNU_SIZE)
	MenuItem(1,	"x2.0	Double size")
	MenuItem(2,	"x1.5")
	MenuBar()
	MenuItem(0,	"x1.0	Original size")
	MenuBar()
	MenuItem(3,	"x0.9")
	MenuItem(4,	"x0.8")
	MenuItem(5,	"x0.7")
	MenuItem(6,	"x0.6")
	MenuItem(7,	"x0.5	Half size")
	MenuItem(8,	"x0.4")
	MenuItem(9,	"x0.3")
	MenuItem(10,"x0.2")
	MenuItem(11,"x0.1	Smallest size")
EndIf
;}
;*********************************************************************

PrefsInit(Prefs$, #G_PrefsLoad)	; SetWindowCallback(@WinCallback())

Top_Update()

DisableGadget(#G_CLIPBOARD, Bool(IsClipboardFormatAvailable_(#CF_BITMAP)=0))
DisableGadget(#G_PASTE, 1)
SendMessage_(GadgetID(#G_FILE),#CB_SETDROPPEDWIDTH, 1.2 * #WIN_W, #Null)
;x	=	SendMessage_(GadgetID(#G_FILE),#CB_GETDROPPEDWIDTH, #Null,#Null)

EnableWindowDrop(#W_MAIN, #PB_Drop_Files, #PB_Drag_Enter|#PB_Drag_Link)

*hTopPtr	=	SetWindowLongPtr_(GadgetID(#G_TopList), #GWL_WNDPROC, @Top_CallBack())

Gadget_Update()
Gadget_SetPanel()

; Add Clipboardimage?
If	IsClipboardFormatAvailable_(#CF_BITMAP)
	If	GetClipboardImage(#I_TEMP, 32)
		Clip_Add(#I_TEMP)
		FreeImage(#I_TEMP)
	EndIf
EndIf

CompilerIf	#PB_Compiler_Debugger	=	0	; Parameter: Filename [Password]
	t$	=	ProgramParameter()
	If	t$
		XorCrypt::SetPassword(ProgramParameter(1))
		Init_Clear()
		Image_Init(t$, 0, 0)
	EndIf
CompilerEndIf

HideWindow(#W_MAIN, 0)
StickyWindow(#W_MAIN, Bool(RS_Prefs\IsTop & #PB_ListIcon_Checked))

Repeat

	Event	=	WaitWindowEvent()

	; **********************************
	;{ Image load / drop / Size-Menu }
	Select	Event
		Case	#PB_Event_Gadget

			Gadget	=	EventGadget()

			Select	Gadget
				Case	#G_OPEN

					t$	=	OpenFileRequester("Load image", GetGadgetText(#G_FILE), "All images|" + PeekS(?l_IM) + PeekS(?l_ID) + "|All files|*.*", Pattern, #PB_Requester_MultiSelection);, WindowID(#W_MAIN))

					If	t$

						Pattern	=	SelectedFilePattern()

						While	t$
							Gadget_AddFile(#G_FILE, t$)
							t$	=	NextSelectedFileName()
						Wend

						If	RS_Prefs\IsAuto
							Gadget	=	#G_SHOW	; autostart?
						EndIf

					EndIf

				Case	#G_TopList
					If	EventType()	=	#PB_EventType_LeftDoubleClick
						Gadget	=	#G_TopShow
					EndIf

				Case	#G_FILE
					Select	EventType()
						Case	#PB_EventType_Change
							If	GetGadgetState(#G_PANEL)	=	#Panel_Anim
								If	GetGadgetState(#G_FrameShow)
									Gadget	=	#G_FrameShow
								ElseIf	GetGadgetState(#G_FramePreview)
									Gadget	=	#G_FramePreview
								EndIf
							Else
								SetGadgetState(#G_FrameShow, 0)
								SetGadgetState(#G_FramePreview, 0)
							EndIf
					EndSelect

				Case	#G_PATH
					t$	=	GetGadgetText(#G_FILE)
					If	t$
						Tools::Browse(t$)	:	Delay(1000)
					EndIf

				Case	#G_FrameX
					If	EventType()	=	#PB_EventType_Change	And	GetGadgetState(#G_FramePreview)
						Gadget	=	#G_FramePreview
					EndIf

			EndSelect

		Case	#PB_Event_WindowDrop
			Select	EventDropType()
				Case	#PB_Drop_Files
					t$	=	EventDropFiles()
					If	t$
						Gadget_AddFile(#G_FILE, t$)
						Frame_Clear()
						Event	=	#PB_Event_Gadget
						Select	GetGadgetState(#G_PANEL)
							Case	#Panel_Anim
								If	GetGadgetState(#G_FrameShow)
									Gadget	=	#G_FrameShow
								ElseIf	GetGadgetState(#G_FramePreview)
									Gadget	=	#G_FramePreview
								Else
									Gadget	=	#G_SHOW
								EndIf
							Default
								Gadget	=	#G_SHOW
								SetGadgetState(#G_FrameShow, 0)
								SetGadgetState(#G_FramePreview, 0)
						EndSelect
					EndIf
			EndSelect

		Case	#WM_KEYDOWN
			If	GetAsyncKeyState_(#VK_F5)	&	$1	;$8000
				Event	=	#PB_Event_Gadget	:	Gadget	=	#G_IsOff
				SetGadgetState(#G_IsOff, GetGadgetState(#G_IsOff)!1)
				While	WindowEvent()	Or	GetAsyncKeyState_(#VK_F5)	&	$1	:	Wend	:	Delay(15)
			EndIf

		Case	#PB_Event_Menu

			i	=	EventMenu()
			If	i	>=	0	;And	i	<>	iMenu
				SetMenuItemState(#MNU_SIZE, RS_Image\DefMenuID, 0)
				SetMenuItemState(#MNU_SIZE, i, 1)
				SetGadgetText(#G_FrameSize, Mid(GetMenuItemText(#MNU_SIZE, i), 2, 3))
				RS_Image\DefMenuID	=	i
				Event	=	#PB_Event_Gadget	:	Gadget	=	#G_FramePreview
			EndIf

		Default

			Select	EventwParam()
				Case	#VK_F1	:	Event	=	#PB_Event_Gadget	:	Gadget	=	#G_SHOW
				Case	#VK_F2	:	Event	=	#PB_Event_Gadget	:	Gadget	=	#G_TopShow
				Case	#VK_F3	:	Event	=	#PB_Event_Gadget	:	Gadget	=	#G_CLIPBOARD
				Case	#VK_F11	:	Gadget_All(#PB_Checkbox_Checked)		:	I_INFO("All ON!")
				Case	#VK_F12	:	Gadget_All(#PB_Checkbox_Unchecked)	:	I_INFO("All OFF!")
			EndSelect

			If	iClipCount	<>	GetClipboardSequenceNumber_()
				iClipCount	=	GetClipboardSequenceNumber_()
				i	=	Bool(IsClipboardFormatAvailable_(#CF_BITMAP)=0)
				DisableGadget(#G_CLIPBOARD, i)
				DisableGadget(#G_PassClip, i)
			EndIf

	EndSelect
	;}
	; **********************************

	Select	Event

		Case	#PB_Event_Gadget

			;Gadget	=	EventGadget()

			Select	Gadget

				Case	#G_PANEL
					If	EventType()	=	#PB_EventType_Change
						Gadget_SetPanel()
					EndIf

				Case	#G_REMOVE
					If	CountGadgetItems(#G_FILE)	>	0
						i	=	GetGadgetState(#G_FILE)
						RemoveGadgetItem(#G_FILE, i)
						If	CountGadgetItems(#G_FILE)	>	0
							SetGadgetState(#G_FILE, Tools::Min(i, Tools::Max(0, CountGadgetItems(#G_FILE) - 1)))
						Else
							SetGadgetText(#G_FILE, #Null$)
						EndIf
					EndIf

				Case	#G_IsOff
					RS_Image\IsOff	=	GetGadgetState(#G_IsOff)
					Gadget_DisableRange(#Gadget_Start, #Gadget_End, RS_Image\IsOff)
					While	WindowEvent()	:	Wend	:	Delay(100)

				Case	#G_SHOW, #G_CLIPBOARD, #G_PASTE
					; ************************************************************************************************************
					; ************************************************************************************************************
					;{ Show image with settings }

					IsShow	=	#True
					RS_Image\x	=	0
					RS_Image\y	=	0

					If	Gadget	=	#G_PASTE
						IsShow	=	Clip_List()	; Clipboard-Image?
						If	IsShow
							Gadget	=	#G_CLIPBOARD
						EndIf
					EndIf

					If	IsShow

						ClearStructure(@RS_Info, RS_Info)	; important!RS_Info\IsInfo	=	#False

						RS_Prefs\IsBlink	=	Bool(GetGadgetItemState(#G_PrefsList, #PL_BLINK) & #PB_ListIcon_Checked)	*	8	; Blink?

						Repeat	; Reset in popup

							RS_Prefs\IsRaw				=	GetGadgetItemState(#G_PrefsList, #PL_RAW)		;	&	#PB_ListIcon_Checked)
							RS_Image\IsFrameNumber	=	GetGadgetState(#G_FrameNumber)	; show Framenumber?

							With	RS_Image

								\IsClipboard	=	Bool(Gadget=#G_CLIPBOARD)	; get image from clipboard?

								Init_Clear()	; All #NULL

								If	GetGadgetState(#G_IsOff)	=	0	; On (Default)
									\IsAlpha		=	GetGadgetState(#G_IsAlpha)
									\IsAngle		=	GetGadgetState(#G_IsAngle)			; Rotate?
									\IsAnimDelay=	GetGadgetState(#G_IsAnimDelay)	; Delay GIF animation?
									\IsAnimFrame=	GetGadgetState(#G_IsAnimFrame)	; Frame only of GIF animation?
									\IsAnimNumb	=	GetGadgetState(#G_IsAnimNumb)		; #End Pong GIF animation?
									\IsAnimStart=	GetGadgetState(#G_IsAnimStart)	; Start Ping GIF animation?
									\IsAnimLoop	=	GetGadgetState(#G_IsAnimLoop)		; Ping/Pong
									\IsBorder	=	GetGadgetState(#G_IsBorder)
									\IsClear		=	GetGadgetState(#G_IsClear)			; Clearcolor
									\IsColor		=	GetGadgetState(#G_IsColor)			; Colorize
									\IsContrast	=	GetGadgetState(#G_IsContrast)
									\IsCrop		=	GetGadgetState(#G_IsCrop)
									\IsCut		=	GetGadgetState(#G_IsCut)
									\IsEncode	=	GetGadgetState(#G_IsEncode)
									\IsFilter	=	GetGadgetState(#G_IsFilter)
									\IsFalse		=	GetGadgetState(#G_IsFalse)
									\IsFlip		=	GetGadgetState(#G_IsFlip)
									\IsForm		=	GetGadgetState(#G_IsForm)
									\IsGhost		=	GetGadgetState(#G_IsGhost)			; Ghosting / Fade
									\IsGrey		=	GetGadgetState(#G_IsGrey)
									\IsInvert	=	GetGadgetState(#G_IsInvert)
									\IsPale		=	GetGadgetState(#G_IsPale)
									\IsShadow	=	GetGadgetState(#G_IsShadow)
									\IsShift		=	GetGadgetState(#G_IsShift)
									\IsShine		=	GetGadgetState(#G_IsShine)
									\IsZoom		=	GetGadgetState(#G_IsZoom)
									\IsSwap		=	GetGadgetState(#G_IsSwap)
								EndIf

								If	\IsAlpha	:	\DefAlpha		=	GetGadgetState(#G_DefAlpha)		:	EndIf
								If	\IsFalse	:	\DefFalseMode	=	GetGadgetState(#G_DefFalseMode)	:	EndIf
								If	\IsFilter:	\DefFilterMode	=	GetGadgetState(#G_DefFilterMode)	:	EndIf
								If	\IsGrey	:	\DefGreyMode	=	GetGadgetState(#G_DefGreyMode)	:	EndIf
								If	\IsInvert:	\DefInvertMode	=	GetGadgetState(#G_DefInvertMode)	:	EndIf
								If	\IsAngle	:	\DefAngle		=	GetGadgetState(#G_DefAngle)		:	EndIf
								If	\IsContrast:\DefContrast	=	GetGadgetState(#G_DefContrast)	:	EndIf
								If	\IsSwap	:	\DefSwapMode	=	GetGadgetState(#G_DefSwapMode)	:	EndIf

								If	\IsColor
									\DefColor		=	2.55	*	GetGadgetState(#G_DefColor)
									\DefColorRGB	=	GetGadgetData(#G_DefColorRGB)	; * Data *
									\DefColorRGB	|	(\DefColor	<<	24)
								EndIf

								If	\IsClear
									\DefClearRGB	=	GetGadgetData(#G_DefClearRGB)	; * Data *
									\DefClearRange	=	GetGadgetState(#G_DefClearRange)
								EndIf

								If	\IsPale
									\DefPale		=	GetGadgetState(#G_DefPale)
									\DefPaleMode=	GetGadgetState(#G_DefPaleMode)
								EndIf

								If	\IsShine
									\DefShine	=	GetGadgetState(#G_DefShine)
									\DefShineMode=	GetGadgetState(#G_DefShineMode)
								EndIf

								If	\IsEncode
									\DefEncodeMode	=	GetGadgetState(#G_DefEncodeMode)
									\IsFloyd			=	#PB_Image_FloydSteinberg	*	Bool(GetGadgetState(#G_IsFloyd)	=	#PB_Checkbox_Checked)
								EndIf

								If	\IsFlip	;=	#PB_Checkbox_Checked
									Select	GetGadgetState(#G_DefFlipMode)
										Case	0	:	\DefFlipMode	=	#Flag_FlipX
										Case	1	:	\DefFlipMode	=	#Flag_FlipY
										Case	2	:	\DefFlipMode	=	#Flag_FlipX|#Flag_FlipY
									EndSelect
								EndIf

								If	\IsBorder
									\DefBorder		=	GetGadgetState(#G_DefBorder)
									\DefBorderRGB	=	GetGadgetData(#G_DefBorderRGB)	; * Data *
								EndIf

								If	\IsZoom	;=	#PB_Checkbox_Checked
									\DefZoomX	=	0.01	*	GetGadgetState(#G_DefZoom)	; zoom %width & zoom %height
									\DefZoomY	=	\DefZoomX
								EndIf

								; GHOST
								If	\IsGhost
									\DefGhost	=	GetGadgetState(#G_DefGhost)
									\IsGhostC	=	GetGadgetState(#G_IsGhostC)
									\IsGhostL	=	GetGadgetState(#G_IsGhostL)
									\IsGhostR	=	GetGadgetState(#G_IsGhostR)
									\IsGhostT	=	GetGadgetState(#G_IsGhostT)
									\IsGhostB	=	GetGadgetState(#G_IsGhostB)
								EndIf

								If	\IsCut	:	\DefCutMode	=	GetGadgetState(#G_DefCutMode)	:	\DefCutRGB	=	GetGadgetData(#G_DefCutRGB)	:	EndIf	; * Data *

								If	\IsCrop
									\IsCropB	=	GetGadgetState(#G_IsCropB)	:	If	\IsCropB	:	\DefCropB	=	GetGadgetState(#G_DefCropB)	:	EndIf
									\IsCropL	=	GetGadgetState(#G_IsCropL)	:	If	\IsCropL	:	\DefCropL	=	GetGadgetState(#G_DefCropL)	:	EndIf
									\IsCropR	=	GetGadgetState(#G_IsCropR)	:	If	\IsCropR	:	\DefCropR	=	GetGadgetState(#G_DefCropR)	:	EndIf
									\IsCropT	=	GetGadgetState(#G_IsCropT)	:	If	\IsCropT	:	\DefCropT	=	GetGadgetState(#G_DefCropT)	:	EndIf
								EndIf

								If	\IsShadow
									\DefShadow		=	GetGadgetState(#G_DefShadow)
									\DefShadowLumen=	GetGadgetState(#G_DefShadowLumen)
									\IsShadowX		=	GetGadgetState(#G_IsShadowX)	:	If	\IsShadowX	:	\DefShadowX	=	GetGadgetState(#G_DefShadowX)	:	EndIf
									\IsShadowY		=	GetGadgetState(#G_IsShadowY)	:	If	\IsShadowY	:	\DefShadowY	=	GetGadgetState(#G_DefShadowY)	:	EndIf
								EndIf

								If	\IsForm	:	\DefFormMode	=	GetGadgetState(#G_DefFormMode)	:	EndIf

								; GIF	#Frame
								If	\IsAnimFrame	:	\DefAnimFrame	=	GetGadgetState(#G_DefAnimFrame)	:	EndIf
								If	\IsAnimDelay	:	\DefAnimDelay	=	GetGadgetState(#G_DefAnimDelay)	:	EndIf
								If	\IsAnimStart	:	\DefAnimStart	=	GetGadgetState(#G_DefAnimStart)	:	EndIf
								If	\IsAnimNumb		:	\DefAnimNumb	=	GetGadgetState(#G_DefAnimNumb)	:	EndIf

								XorCrypt::SetPassword(GetGadgetText(#G_Password))

							EndWith

						Until	Image_Init(GetGadgetText(#G_FILE), 0, 0)	=	#False	; Loop + Clipboard

						HideWindow(#W_MAIN, 0)	; MUST!

					EndIf	; IsShow?
					;}
					; ************************************************************************************************************
					; ************************************************************************************************************

				Case	#G_DefClearRGB
					If	EventType()	=	#PB_EventType_LeftClick
						i	=	Gadget_ColorReq(#G_DefClearRGB, RS_Image\DefClearRGB)
						If	i	>=	0
							RS_Image\DefClearRGB	=	i
						EndIf
					EndIf

				Case	#G_DefColorRGB
					If	EventType()	=	#PB_EventType_LeftClick
						i	=	Gadget_ColorReq(#G_DefColorRGB, RS_Image\DefColorRGB)
						If	i	>=	0
							RS_Image\DefColorRGB	=	i
						EndIf
					EndIf

				Case	#G_DefBorderRGB
					If	EventType()	=	#PB_EventType_LeftClick
						i	=	Gadget_ColorReq(#G_DefBorderRGB, RS_Image\DefBorderRGB)
						If	i	>=	0
							RS_Image\DefBorderRGB	=	i
						EndIf
					EndIf

				Case	#G_DefCutRGB
					If	EventType()	=	#PB_EventType_LeftClick
						i	=	Gadget_ColorReq(#G_DefCutRGB, RS_Image\DefCutRGB)
						If	i	>=	0
							RS_Image\DefCutRGB	=	i
						EndIf
					EndIf

				Case	#G_IsSM0	To	#G_IsSM6
					RS_Image\DefShiftMask	!	(1	<<	(Gadget - #G_IsSM0))
					SetGadgetText(Gadget, Str(GetGadgetState(Gadget)))

				Case	#G_TopRename	:	Top_Rename(GetGadgetState(#G_TopList))
				Case	#G_TopRemove	:	Top_Remove(GetGadgetState(#G_TopList))
				Case	#G_TopList		:	Top_Select(GetGadgetState(#G_TopList))
				Case	#G_TopShow		:	Top_Show(GetGadgetState(#G_TopList))
				Case	#G_TopPath		:	Top_Path(GetGadgetState(#G_TopList))
				Case	#G_TopCopy
					SetActiveGadget(#G_TopFile)
					SetClipboardText(GetGadgetText(#G_TopFile))
					SendMessage_(GadgetID(#G_TopFile), #EM_SETSEL, 0, -1)
					I_STATE("Copy")

				Case	#G_FrameID, #G_FrameShow
					; **********************
					;{ *** ANIM / FRAME *** }
					If	GetGadgetState(#G_FrameShow)
						Frame_Show(GetGadgetText(#G_FILE), GetGadgetState(#G_FrameID)-1)
					EndIf
				Case	#G_FrameSave
					Image_Save(#I_SHEET)
				Case	#G_FrameCopy
					If	IsImage(#I_SHEET)
						SetClipboardImage(#I_SHEET)
						Clip_Add(#I_SHEET)
						For	i	=	0	To	5
							I_INFO("")	:	Delay(50)
							I_INFO("Frame(s) copied to clipboard.")	:	Delay(50)
						Next
					EndIf
				Case	#G_FramePreview, #G_FrameBorder, #G_FrameNumber
					If	GetGadgetState(#G_FramePreview)
						Frame_Preview(GetGadgetText(#G_FILE))
						DisableGadget(#G_FrameCopy, Bool(IsImage(#I_SHEET)<=0))
						DisableGadget(#G_FrameSave, Bool(IsImage(#I_SHEET)<=0))
					EndIf
				Case	#G_FrameSize
					DisplayPopupMenu(#MNU_SIZE, WindowID(#W_MAIN))	;If	GetGadgetState(#G_FramePreview)	:	Frame_Preview(GetGadgetText(#G_FILE))	:	EndIf
				Case	#G_FrameClear
					Frame_Clear()
					SetGadgetState(#G_FrameShow,		0)
					SetGadgetState(#G_FramePreview,	0)
					;}
					; **********************

				Case	#G_PrefsList
					; **************************************
					;{ Select entry & update setup in list }
					If	EventType()	=	#PB_EventType_LeftClick

						RS_Prefs\IsAlias	=	GetGadgetItemState(#G_PrefsList, #PL_ALIAS)	&	#PB_ListIcon_Checked
						RS_Prefs\IsAuto	=	GetGadgetItemState(#G_PrefsList, #PL_AUTO)	&	#PB_ListIcon_Checked
						RS_Prefs\IsHide	=	GetGadgetItemState(#G_PrefsList, #PL_HIDE)	&	#PB_ListIcon_Checked
						RS_Prefs\IsESC		=	GetGadgetItemState(#G_PrefsList, #PL_ESC)		&	#PB_ListIcon_Checked
						RS_Prefs\IsRaw		=	GetGadgetItemState(#G_PrefsList, #PL_RAW)		&	#PB_ListIcon_Checked
						RS_Prefs\IsExist	=	GetGadgetItemState(#G_PrefsList, #PL_EXIST)	&	#PB_ListIcon_Checked

						If	(GetGadgetItemState(#G_PrefsList, #PL_TOP)	&	#PB_ListIcon_Checked)	<>	(RS_Prefs\IsTop & #PB_ListIcon_Checked)
							RS_Prefs\IsTop	=	GetGadgetItemState(#G_PrefsList, #PL_TOP)
							StickyWindow(#W_MAIN, Bool(RS_Prefs\IsTop & #PB_ListIcon_Checked))
						EndIf

						If	(GetGadgetItemState(#G_PrefsList, #PL_INFO)	&	#PB_ListIcon_Checked)	<>	RS_Prefs\IsInfo
							RS_Prefs\IsInfo	=	GetGadgetItemState(#G_PrefsList, #PL_INFO)	&	#PB_ListIcon_Checked
							If	RS_Prefs\IsInfo & #PB_ListIcon_Checked	; Checked?
								SetWindowCallback(@Win_Callback())
							Else
								SetWindowCallback(#Null)
								I_INFO(RS_Prefs\Ver$)
							EndIf
						EndIf

					EndIf
					;}
					; **************************************

				Case	#G_IsPass
					; "●"	=	SendMessage_(GadgetID(#G_Password), #EM_GETPASSWORDCHAR, 0, 0)
					SendMessage_(GadgetID(#G_Password), #EM_SETPASSWORDCHAR, 9679 * Bool(GetGadgetState(#G_IsPass)=#PB_Checkbox_Unchecked), 0)
					SetActiveGadget(#G_Password)
				Case	#G_PassClear
					XorCrypt::SetPassword(#Null$)
					SetGadgetText(#G_Password, #Null$)
				Case	#G_PassEncrypt	:	File_Encrypt()
				Case	#G_PassDecrypt	:	File_Decrypt()
				Case	#G_PassClip		:	Clip_Encrypt()

				Case	#G_PWRestoreText
					; Restore password
					SetGadgetState(#G_IsPWRestore, Bool(GetGadgetState(#G_IsPWRestore))!1)
					Gadget_Update()

				Case	#G_PrefsSave

					t$	=	SaveFileRequester("Save preferences", Prefs$, "Preferences|*.prefs|All files|*.*", 0);, WindowID(#W_MAIN))

					If	t$
						If	FileSize(t$)	>	0	And	Tools::InfoRequest("Save preferences", t$ + "||already exist, overwrite?", "Yes;No") <> #Null
							t$	=	#Null$
						EndIf
						If	t$
							Prefs$	=	t$	:	PrefsInit(Prefs$, #G_PrefsSave)
						EndIf
					EndIf

				Case	#G_PrefsLoad

					t$	=	OpenFileRequester("Load preferences", Prefs$, "Preferences|*.prefs|All files|*.*", 0);, WindowID(#W_MAIN))

					If	t$
						Prefs$	=	t$	:	PrefsInit(Prefs$, #G_PrefsLoad)
						Top_Update()
					EndIf

				Case	#G_PrefsDefault

					i	=	GetGadgetState(#G_PrefsList)

					PrefsInit("", #G_PrefsDefault)

					SetGadgetState(#G_IsPass, #PB_Checkbox_Unchecked)
					SendMessage_(GadgetID(#G_Password), #EM_SETPASSWORDCHAR, 9679, 0)	; "●"

					Frame_Clear()
					SetGadgetState(#G_FrameShow, 0)
					SetGadgetState(#G_FramePreview, 0)

					SetGadgetState(#G_PrefsList, i)
					Gadget_SetPanel()

				Default	; *** ⚪ ⚫ Disable Def??? ***
					If	IsGadget(Gadget)	And	GadgetType(Gadget)	=	#PB_GadgetType_CheckBox
						Gadget_Update()
					EndIf

			EndSelect

		Case #WM_LBUTTONDOWN
			SendMessage_(WindowID(#W_MAIN), #WM_NCLBUTTONDOWN, #HTCAPTION, 0)

; 		Case	#WM_KEYDOWN
; 			Select	EventwParam()
; 				Case	#VK_ESCAPE
; 					Break
; 			EndSelect

		Case	#PB_Event_CloseWindow

			Break	; end

	EndSelect

ForEver

If	GetGadgetItemState(#G_PrefsList, #PL_CLEAR)	&	#PB_ListIcon_Checked
	If	OpenClipboard_(0)
		EmptyClipboard_()
		CloseClipboard_()
	EndIf
EndIf
If	GetGadgetItemState(#G_PrefsList, #PL_SAVE)	&	#PB_ListIcon_Checked
	PrefsInit(RS_Prefs\Path$, #G_PrefsSave)
EndIf

FreeMenu(#MNU_ANIM)
FreeMenu(#MNU_SHOW)
FreeMenu(#MNU_SIZE)

CloseWindow(#W_MAIN)

; https://www.compart.com/en/unicode/block/U+1F300
; "🔑 🖫 🗁 🖿 🗺 📋 📂 🗺 🗶🗙 ● ⮀ ☁ 🔒 🔓 ☆ ★ ✷ ✭ ✩ ✯ ✘ 👀 👁 ⭐ ⮀ ⮁ ∞ ≡ ▶ 💥 ⚡ 🖕 ↱↲ ⍟ ⃝ ▶ 🛈 ↕ 𓂀 ⭐ 🎬 🎭 🎫 🎞 🎟 ⏱ ⚪ ⚫ 🖬 🖪 🖫 🗐 ⎘ ⧉ ▦ 🗁 📋"

DataSection
	l_IM:	:	Data.s	"*.PNG;*.APNG;*.BMP;*.DIP;*.RLE;*.JPG;*.JPEG;*.JPE;*.ICO;*.IFF;*.LBM;*.IBM;*.ANIM;*.WMF;*.EMF;*.GIF;*.GIFF;*.TIF;*.TIFF;*.TGA;*.JP2;*.J2K;*.JPF;*.JPG2;*.JPX;*.JPM;*.MJ2;*.MJP2;*.ABK;*.BLZ;*.BZ;*.BZ2;*.LZMA;*.PP;*.PP11;*.PP20;*.IM;*.IMP;*.XPK;*.XUP;*.XOR"
	l_ID:	:	Data.s	"|PNG/APNG - Portable Network Graphics|*.PNG;*.APNG"	+
	     	 	      	"|BMP/DIP/RLE - Windows Bitmap|*.BMP;*.DIP;*.RLE"	+
	     	 	      	"|JPG/JPEG/JPE - Joint Photographic Experts Group|*.JPG;*.JPEG;*.JPE"	+
	     	 	      	"|ICO - Windows Icon|*.ICO"	+
	     	 	      	"|WMF/EMF - Windows Metafiles|*.WMF;*.EMF"	+
	     	 	      	"|GIF - Graphics Interchange Format|*.GIF;*.GIFF"	+
	     	 	      	"|TIF/TIFF - Tagged Image File Format|*.TIF;*.TIFF"	+
	     	 	      	"|TGA - Truevision Targa|*.TGA"	+
	     	 	      	"|JP2/J2K/JPF/JPG2/JPX - JPEG 2000 Format|*.JP2;*.J2K;*.JPF;*.JPG2;*.JPX"	+
	     	 	      	"|JPM/MJP/MJP2 - JPEG 2000 Multi Layer Format|*.JPM;*.MJ2;*.MJP2"	+
	     	 	      	"|IFF/LBM/IBM/ANIM - Amiga Interchange Format|*.IFF;*.LBM;*.IBM;*.ANIM"	+
	     	 	      	"|PP/IMP/XPK/ABK - Amiga Packed Format|*.ABK;*.PP;*.PP11;*.PP20;*.IM;*.IMP;*.XPK"	+
	     	 	      	"|XOR - AlPha EnCrypted|*.XOR"

	t_About:	:	IncludeBinary	"..\..\..\Alpha2\Include\About.rtf"	:	e_About:
EndDataSection
; IDE Options = PureBasic 6.30 (Windows - x86)
; Folding = AA--AAAAAAAAAAAAAAAAAAAAAg
; Optimizer
; EnableXP
; SharedUCRT
; UseIcon = Include\Projekt.ico
; Executable = AlPha2_x64.exe
; CompileSourceDirectory
; Compiler = PureBasic 6.30 (Windows - x64)