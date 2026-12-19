unit ufrmOSStartpage;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit,
  cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ComCtrls, ToolWin, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, cxMemo, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid;

type
  TPCTSecureForm1 = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    pnlDocumentation: TJvCaptionPanel;
    pnlAccounting: TJvCaptionPanel;
    pnlWorkOrderHistory: TJvCaptionPanel;
    pnlInstall: TJvCaptionPanel;
    lblJobName: TLabel;
    lblJobNum: TLabel;
    lblPart: TLabel;
    lblContractor: TLabel;
    lblBuyer: TLabel;
    lblRegion: TLabel;
    lblLocation: TLabel;
    lblStreetNum: TLabel;
    lblStreetName: TLabel;
    edJobName: TcxDBTextEdit;
    edJobNum: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edBuyer: TcxDBTextEdit;
    edRegion: TcxDBTextEdit;
    edJobLocation: TcxDBTextEdit;
    edStreetNum: TcxDBTextEdit;
    edStreetName: TcxDBTextEdit;
    lblLotNum: TLabel;
    edLotNum: TcxDBTextEdit;
    lblDateShipped: TLabel;
    lblInstallCrew: TLabel;
    lblDateInstalled: TLabel;
    lbl: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    Notes: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBMemo1: TcxDBMemo;
    cxDBMemo2: TcxDBMemo;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  PCTSecureForm1: TPCTSecureForm1;

implementation

{$R *.dfm}
begin
end.
