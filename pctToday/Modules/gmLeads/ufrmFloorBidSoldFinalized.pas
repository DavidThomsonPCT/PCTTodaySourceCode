unit ufrmFloorBidSoldFinalized;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxTextEdit, cxCurrencyEdit, cxLabel,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.StdCtrls,
  dxScreenTip, cxClasses, dxCustomHint, cxHint, System.TypInfo, System.Rtti,
  System.StrUtils, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  System.UITypes, cxCheckBox, JvExControls, JvLabel, JvDBControls;

type
  TfrmFloorBidSoldFinalized = class(TForm)
    cmdProductLineBids: TADOCommand;
    datTile: TADODataSet;
    dsTile: TDataSource;
    datWood: TADODataSet;
    dsWood: TDataSource;
    datCarpet: TADODataSet;
    dsCarpet: TDataSource;
    pnlMain: TPanel;
    pnlFLBid: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edtTLBidSentAmount: TcxDBCurrencyEdit;
    edtWDBidSentAmount: TcxDBCurrencyEdit;
    edtCPBidSentAmount: TcxDBCurrencyEdit;
    edtTLBidSentDate: TcxDBDateEdit;
    edtWDBidSentDate: TcxDBDateEdit;
    edtCPBidSentDate: TcxDBDateEdit;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    pnlFLSold: TJvCaptionPanel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    edtTLSoldAmount: TcxDBCurrencyEdit;
    edtWDSoldAmount: TcxDBCurrencyEdit;
    edtCPSoldAmount: TcxDBCurrencyEdit;
    edtTLSoldDate: TcxDBDateEdit;
    edtWDSoldDate: TcxDBDateEdit;
    edtCPSoldDate: TcxDBDateEdit;
    pnlFLFinal: TJvCaptionPanel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    edtTLFinalAmount: TcxDBCurrencyEdit;
    edtWDFinalAmount: TcxDBCurrencyEdit;
    edtCPFinalAmount: TcxDBCurrencyEdit;
    edtTLFinalDate: TcxDBDateEdit;
    edtWDFinalDate: TcxDBDateEdit;
    edtCPFinalDate: TcxDBDateEdit;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    datFloor: TADODataSet;
    dsFloor: TDataSource;
    cxLabel13: TcxLabel;
    cxLabel14: TcxLabel;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    cxLabel17: TcxLabel;
    cxLabel18: TcxLabel;
    edtTLBidSquareFoot: TcxDBCurrencyEdit;
    edtWDBidSquareFoot: TcxDBCurrencyEdit;
    edtCPBidSquareFoot: TcxDBCurrencyEdit;
    edtTLSoldSquareFoot: TcxDBCurrencyEdit;
    edtWDSoldSquareFoot: TcxDBCurrencyEdit;
    edtCPSoldSquareFoot: TcxDBCurrencyEdit;
    edtTLFinalSquareFoot: TcxDBCurrencyEdit;
    edtWDFinalSquareFoot: TcxDBCurrencyEdit;
    edtCPFinalSquareFoot: TcxDBCurrencyEdit;
    edtBidSentByTL: TcxDBTextEdit;
    edtBidSentByWD: TcxDBTextEdit;
    edtBidSentByCP: TcxDBTextEdit;
    edtSoldByTL: TcxDBTextEdit;
    edtSoldByWD: TcxDBTextEdit;
    edtSoldByCP: TcxDBTextEdit;
    edtFinalByTL: TcxDBTextEdit;
    edtFinalByWD: TcxDBTextEdit;
    edtFinalByCP: TcxDBTextEdit;
    cxLabel22: TcxLabel;
    cxLabel23: TcxLabel;
    cxLabel24: TcxLabel;
    ToolButton3: TToolButton;
    btnGold: TToolButton;
    cxLabel21: TcxLabel;
    edtTLFinalMargin: TcxDBCurrencyEdit;
    edtWDFinalMargin: TcxDBCurrencyEdit;
    edtCPFinalMargin: TcxDBCurrencyEdit;
    qryFLPriceSchedule: TADODataSet;
    dsFLPriceSchedule: TDataSource;
    edtTLBidMargin: TcxDBCurrencyEdit;
    edtWDBidMargin: TcxDBCurrencyEdit;
    edtCPBidMargin: TcxDBCurrencyEdit;
    cxLabel19: TcxLabel;
    edtTLBidRevision: TcxDBCurrencyEdit;
    cxLabel20: TcxLabel;
    edtWDBidRevision: TcxDBCurrencyEdit;
    edtCPBidRevision: TcxDBCurrencyEdit;
    cxLabel11: TcxLabel;
    cxLabel25: TcxLabel;
    edtTLSoldMargin: TcxDBCurrencyEdit;
    edtTLSoldRevision: TcxDBCurrencyEdit;
    edtWDSoldMargin: TcxDBCurrencyEdit;
    edtWDSoldRevision: TcxDBCurrencyEdit;
    edtCPSoldMargin: TcxDBCurrencyEdit;
    edtCPSoldRevision: TcxDBCurrencyEdit;
    cxLabel12: TcxLabel;
    edtTLFinalRevision: TcxDBCurrencyEdit;
    edtWDFinalRevision: TcxDBCurrencyEdit;
    edtCPFinalRevision: TcxDBCurrencyEdit;
    qryFLCurrentPriceSchedule: TADODataSet;
    cbTLBid: TcxCheckBox;
    cbWDBid: TcxCheckBox;
    cbCPBid: TcxCheckBox;
    cbTLSold: TcxCheckBox;
    cbWDSold: TcxCheckBox;
    cbCPSold: TcxCheckBox;
    cbTLFinal: TcxCheckBox;
    cbWDFinal: TcxCheckBox;
    cbCPFinal: TcxCheckBox;
    Label2: TcxLabel;
    Label3: TcxLabel;
    Label4: TcxLabel;
    lbTLBidClosed: TcxLabel;
    lbWDBidClosed: TcxLabel;
    lbCPBidClosed: TcxLabel;
    lbTLSoldClosed: TcxLabel;
    lbWDSoldClosed: TcxLabel;
    lbCPSoldClosed: TcxLabel;
    lbTLFinalClosed: TcxLabel;
    lbWDFinalClosed: TcxLabel;
    lbCPFinalClosed: TcxLabel;
    cxLabel10: TcxLabel;
    cbSSBid: TcxCheckBox;
    edtSSBidSentAmount: TcxDBCurrencyEdit;
    edtSSBidSquareFoot: TcxDBCurrencyEdit;
    edtSSBidMargin: TcxDBCurrencyEdit;
    edtSSBidRevision: TcxDBCurrencyEdit;
    edtSSBidSentDate: TcxDBDateEdit;
    edtBidSentBySS: TcxDBTextEdit;
    lbSSBidClosed: TcxLabel;
    datSolidSurface: TADODataSet;
    dsSolidSurface: TDataSource;
    cxLabel26: TcxLabel;
    cbSSSold: TcxCheckBox;
    edtSSSoldAmount: TcxDBCurrencyEdit;
    edtSSSoldSquareFoot: TcxDBCurrencyEdit;
    edtSSSoldMargin: TcxDBCurrencyEdit;
    edtSSSoldRevision: TcxDBCurrencyEdit;
    edtSSSoldDate: TcxDBDateEdit;
    edtSoldBySS: TcxDBTextEdit;
    lbSSSoldClosed: TcxLabel;
    cxLabel28: TcxLabel;
    cbSSFinal: TcxCheckBox;
    edtSSFinalAmount: TcxDBCurrencyEdit;
    edtSSFinalSquareFoot: TcxDBCurrencyEdit;
    edtSSFinalMargin: TcxDBCurrencyEdit;
    edtSSFinalRevision: TcxDBCurrencyEdit;
    edtSSFinalDate: TcxDBDateEdit;
    edtFinalBySS: TcxDBTextEdit;
    lbSSFinalClosed: TcxLabel;
    qrySSCurrentPriceSchedule: TADODataSet;
    pnlEstimates: TPanel;
    pnlFLEstmate: TJvCaptionPanel;
    edtFLPriceScheduleID: TcxDBLookupComboBox;
    Label353: TcxLabel;
    pnlCounterTopEst: TJvCaptionPanel;
    edtSSPriceScheduleID: TcxDBLookupComboBox;
    cxLabel27: TcxLabel;
    qrySSPriceSchedule: TADODataSet;
    dsSSPriceSchedule: TDataSource;
    ToolButton4: TToolButton;
    btnSilver: TToolButton;
    qrySilverGold: TADODataSet;
    cxLabel37: TcxLabel;
    cxLabel38: TcxLabel;
    edtSSCompleteDate: TcxDBDateEdit;
    edtSSCompleteBy: TcxDBTextEdit;
    edtTLCompleteDate: TcxDBDateEdit;
    edtTLCompleteBy: TcxDBTextEdit;
    edtWDCompleteDate: TcxDBDateEdit;
    edtWDCompleteBy: TcxDBTextEdit;
    edtCPCompleteDate: TcxDBDateEdit;
    edtCPCompleteBy: TcxDBTextEdit;
    procedure datTileNewRecord(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnGoldClick(Sender: TObject);
    procedure datTileBeforePost(DataSet: TDataSet);
    procedure edtTLBidSentAmountPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbTLBidClick(Sender: TObject);
    procedure cbWDBidClick(Sender: TObject);
    procedure cbCPBidClick(Sender: TObject);
    procedure cbTLSoldClick(Sender: TObject);
    procedure cbWDSoldClick(Sender: TObject);
    procedure cbCPSoldClick(Sender: TObject);
    procedure cbTLFinalClick(Sender: TObject);
    procedure cbWDFinalClick(Sender: TObject);
    procedure cbCPFinalClick(Sender: TObject);
    procedure edtTLFinalAmountPropertiesChange(Sender: TObject);
    procedure datWoodBeforePost(DataSet: TDataSet);
    procedure datCarpetBeforePost(DataSet: TDataSet);
    procedure edtTLSoldAmountPropertiesChange(Sender: TObject);
    procedure datSolidSurfaceNewRecord(DataSet: TDataSet);
    procedure datSolidSurfaceBeforePost(DataSet: TDataSet);
    procedure cbSSBidClick(Sender: TObject);
    procedure cbSSSoldClick(Sender: TObject);
    procedure cbSSFinalClick(Sender: TObject);
    procedure datMeasureNewRecord(DataSet: TDataSet);
    procedure edtSSCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtSSCompleteDatePropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
  private
    { Private declarations }
    FUserID: string;
    FShowSold: boolean;
    FShowBid: boolean;
    FJobID: integer;
    FShowFinalized: boolean;
    FIsAdmin: boolean;

    FHasTile, FHasWood, FHasCarpet, FHasSolidSurface: boolean;
    FHasTileBid, FHasWoodBid, FHasCarpetBid, FHasSolidSurfaceBid : boolean;
    FHasTileSold, FHasWoodSold, FHasCarpetSold, FHasSolidSurfaceSold: boolean;
    FHasTileFinal, FHasWoodFinal, FHasCarpetFinal, FHasSolidSurfaceFinal: boolean;
    FIsTileClosed, FIsWoodClosed, FIsCarpetClosed, FIsSolidSurfaceClosed: boolean;
    FLoading, FProduction: boolean;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetFloorInfo(const aJobID: integer);
    procedure GetSolidSurfaceInfo(const aJobID: integer);
    procedure GetTileInfo(const aJobID: integer);
    procedure GetWoodInfo(const aJobID: integer);
    procedure GetCarpetInfo(const aJobID: integer);
    procedure LockDownBid(const aFloorType: String);
    procedure LockDownSold(const aFloorType: String);
    procedure LockDownFinal(const aFloorType: String);
    function CurrentFLPriceScheduleID() : integer;
    function CurrentSSPriceScheduleID() : integer;
    procedure Save;
    procedure GetProducts;
    function DateBackDated(const aDate: TDateTime): Boolean;
public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
    property ShowBid: boolean read FShowBid write FShowBid;
    property ShowSold: boolean read FShowSold write FShowSold;
    property ShowFinalized: boolean read FShowFinalized write FShowFinalized;
    property IsAdmin: boolean read FIsAdmin write FIsAdmin;
  end;

const
  FrameHeight = 43;

var
  frmFloorBidSoldFinalized: TfrmFloorBidSoldFinalized;

implementation

{$R *.dfm}

uses udmProductLines;

procedure TfrmFloorBidSoldFinalized.acCancelExecute(Sender: TObject);
begin
  datFloor.Cancel;
  GetFloorInfo(FJobID);

  datSolidSurface.Cancel;
  GetSolidSurfaceInfo(FJobID);

  datTile.Cancel;
  GetTileInfo(FJobID);

  datWood.Cancel;
  GetWoodInfo(FJobID);

  datCarpet.Cancel;
  GetCarpetInfo(FJobID);

  ToolBar1.SetFocus;
end;

procedure TfrmFloorBidSoldFinalized.acSaveExecute(Sender: TObject);
begin
  Save;
  GetProducts;
  ToolBar1.SetFocus;
end;

procedure TfrmFloorBidSoldFinalized.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSolidSurface.Active and (datSolidSurface.State in [dsEdit, dsInsert])) or
    (datFloor.Active and (datFloor.State in [dsEdit, dsInsert])) or
    (datTile.Active and (datTile.State in [dsEdit, dsInsert])) or
    (datWood.Active and (datWood.State in [dsEdit, dsInsert])) or
    (datCarpet.Active and (datCarpet.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmFloorBidSoldFinalized.btnGoldClick(Sender: TObject);
begin
  cbTLBid.Enabled := btnGold.Down;
  cbWDBid.Enabled := btnGold.Down;
  cbCPBid.Enabled := btnGold.Down;
  cbSSBid.Enabled := btnGold.Down;

  //Solid Surface
  LockDownBid('SolidSurface');
  LockDownSold('SolidSurface');
  LockDownFinal('SolidSurface');

  //Tile
  LockDownBid('Tile');
  LockDownSold('Tile');
  LockDownFinal('Tile');

  //Wood
  LockDownBid('Wood');
  LockDownSold('Wood');
  LockDownFinal('Wood');

  //Carpet
  LockDownBid('Carpet');
  LockDownSold('Carpet');
  LockDownFinal('Carpet');
end;

procedure TfrmFloorBidSoldFinalized.cbCPBidClick(Sender: TObject);
begin
  LockDownBid('Carpet');
  if cbCPBid.Checked then
  begin
    if (Length(edtCPBidSentAmount.Text) = 0) then
    begin
      edtCPBidSentAmount.Style.Color := $00B3B3FF;
      edtCPBidSentAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPBidSentAmount.Style.Color := clWindow;
      edtCPBidSentAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtCPBidSquareFoot.Text) = 0) then
    begin
      edtCPBidSquareFoot.Style.Color := $00B3B3FF;
      edtCPBidSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPBidSquareFoot.Style.Color := clWindow;
      edtCPBidSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtCPBidMargin.Text) = 0) then
    begin
      edtCPBidMargin.Style.Color := $00B3B3FF;
      edtCPBidMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPBidMargin.Style.Color := clWindow;
      edtCPBidMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtCPBidRevision.Text) = 0) then
    begin
      edtCPBidRevision.Style.Color := $00B3B3FF;
      edtCPBidRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPBidRevision.Style.Color := clWindow;
      edtCPBidRevision.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtCPCompleteDate.Text) = 0) then
    begin
      edtCPCompleteDate.Style.Color := $00B3B3FF;
      edtCPCompleteDate.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPCompleteDate.Style.Color := clWindow;
      edtCPCompleteDate.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtCPBidSentAmount.Style.Color := clWindow;
    edtCPBidSentAmount.StyleDisabled.Color := clBtnFace;
    edtCPBidSquareFoot.Style.Color := clWindow;
    edtCPBidSquareFoot.StyleDisabled.Color := clBtnFace;
    edtCPBidMargin.Style.Color := clWindow;
    edtCPBidMargin.StyleDisabled.Color := clBtnFace;
    edtCPBidRevision.Style.Color := clWindow;
    edtCPBidRevision.StyleDisabled.Color := clBtnFace;
    edtCPCompleteDate.Style.Color := clWindow;
    edtCPCompleteDate.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmFloorBidSoldFinalized.cbTLBidClick(Sender: TObject);
begin
  LockDownBid('Tile');
  if cbTLBid.Checked then
  begin
    if (Length(edtTLBidSentAmount.Text) = 0) then
    begin
      edtTLBidSentAmount.Style.Color := $00B3B3FF;
      edtTLBidSentAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLBidSentAmount.Style.Color := clWindow;
      edtTLBidSentAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtTLBidSquareFoot.Text) = 0) then
    begin
      edtTLBidSquareFoot.Style.Color := $00B3B3FF;
      edtTLBidSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLBidSquareFoot.Style.Color := clWindow;
      edtTLBidSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtTLBidMargin.Text) = 0) then
    begin
      edtTLBidMargin.Style.Color := $00B3B3FF;
      edtTLBidMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLBidMargin.Style.Color := clWindow;
      edtTLBidMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtTLBidRevision.Text) = 0) then
    begin
      edtTLBidRevision.Style.Color := $00B3B3FF;
      edtTLBidRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLBidRevision.Style.Color := clWindow;
      edtTLBidRevision.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtTLCompleteDate.Text) = 0) then
    begin
      edtTLCompleteDate.Style.Color := $00B3B3FF;
      edtTLCompleteDate.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLCompleteDate.Style.Color := clWindow;
      edtTLCompleteDate.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtTLBidSentAmount.Style.Color := clWindow;
    edtTLBidSentAmount.StyleDisabled.Color := clBtnFace;
    edtTLBidSquareFoot.Style.Color := clWindow;
    edtTLBidSquareFoot.StyleDisabled.Color := clBtnFace;
    edtTLBidMargin.Style.Color := clWindow;
    edtTLBidMargin.StyleDisabled.Color := clBtnFace;
    edtTLBidRevision.Style.Color := clWindow;
    edtTLBidRevision.StyleDisabled.Color := clBtnFace;
    edtTLCompleteDate.Style.Color := clWindow;
    edtTLCompleteDate.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmFloorBidSoldFinalized.cbWDBidClick(Sender: TObject);
begin
  LockDownBid('Wood');
  if cbWDBid.Checked then
  begin
    if (Length(edtWDBidSentAmount.Text) = 0) then
    begin
      edtWDBidSentAmount.Style.Color := $00B3B3FF;
      edtWDBidSentAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDBidSentAmount.Style.Color := clWindow;
      edtWDBidSentAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtWDBidSquareFoot.Text) = 0) then
    begin
      edtWDBidSquareFoot.Style.Color := $00B3B3FF;
      edtWDBidSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDBidSquareFoot.Style.Color := clWindow;
      edtWDBidSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtWDBidMargin.Text) = 0) then
    begin
      edtWDBidMargin.Style.Color := $00B3B3FF;
      edtWDBidMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDBidMargin.Style.Color := clWindow;
      edtWDBidMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtWDBidRevision.Text) = 0) then
    begin
      edtWDBidRevision.Style.Color := $00B3B3FF;
      edtWDBidRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDBidRevision.Style.Color := clWindow;
      edtWDBidRevision.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtWDCompleteDate.Text) = 0) then
    begin
      edtWDCompleteDate.Style.Color := $00B3B3FF;
      edtWDCompleteDate.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDCompleteDate.Style.Color := clWindow;
      edtWDCompleteDate.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtWDBidSentAmount.Style.Color := clWindow;
    edtWDBidSentAmount.StyleDisabled.Color := clBtnFace;
    edtWDBidSquareFoot.Style.Color := clWindow;
    edtWDBidSquareFoot.StyleDisabled.Color := clBtnFace;
    edtWDBidMargin.Style.Color := clWindow;
    edtWDBidMargin.StyleDisabled.Color := clBtnFace;
    edtWDBidRevision.Style.Color := clWindow;
    edtWDBidRevision.StyleDisabled.Color := clBtnFace;
    edtWDCompleteDate.Style.Color := clWindow;
    edtWDCompleteDate.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmFloorBidSoldFinalized.cbCPFinalClick(Sender: TObject);
begin
  LockDownFinal('Carpet');
  if cbCPFinal.Checked then
  begin
    if (Length(edtCPFinalAmount.Text) = 0) then
    begin
      edtCPFinalAmount.Style.Color := $00B3B3FF;
      edtCPFinalAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPFinalAmount.Style.Color := clWindow;
      edtCPFinalAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtCPFinalSquareFoot.Text) = 0) then
    begin
      edtCPFinalSquareFoot.Style.Color := $00B3B3FF;
      edtCPFinalSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPFinalSquareFoot.Style.Color := clWindow;
      edtCPFinalSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtCPFinalMargin.Text) = 0) then
    begin
      edtCPFinalMargin.Style.Color := $00B3B3FF;
      edtCPFinalMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPFinalMargin.Style.Color := clWindow;
      edtCPFinalMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtCPFinalRevision.Text) = 0) then
    begin
      edtCPFinalRevision.Style.Color := $00B3B3FF;
      edtCPFinalRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPFinalRevision.Style.Color := clWindow;
      edtCPFinalRevision.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtCPFinalAmount.Style.Color := clWindow;
    edtCPFinalAmount.StyleDisabled.Color := clBtnFace;
    edtCPFinalSquareFoot.Style.Color := clWindow;
    edtCPFinalSquareFoot.StyleDisabled.Color := clBtnFace;
    edtCPFinalMargin.Style.Color := clWindow;
    edtCPFinalMargin.StyleDisabled.Color := clBtnFace;
    edtCPFinalRevision.Style.Color := clWindow;
    edtCPFinalRevision.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmFloorBidSoldFinalized.cbTLFinalClick(Sender: TObject);
begin
  LockDownFinal('Tile');
  if cbTLFinal.Checked then
  begin
    if (Length(edtTLFinalAmount.Text) = 0) then
    begin
      edtTLFinalAmount.Style.Color := $00B3B3FF;
      edtTLFinalAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLFinalAmount.Style.Color := clWindow;
      edtTLFinalAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtTLFinalSquareFoot.Text) = 0) then
    begin
      edtTLFinalSquareFoot.Style.Color := $00B3B3FF;
      edtTLFinalSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLFinalSquareFoot.Style.Color := clWindow;
      edtTLFinalSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtTLFinalMargin.Text) = 0) then
    begin
      edtTLFinalMargin.Style.Color := $00B3B3FF;
      edtTLFinalMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLFinalMargin.Style.Color := clWindow;
      edtTLFinalMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtTLFinalRevision.Text) = 0) then
    begin
      edtTLFinalRevision.Style.Color := $00B3B3FF;
      edtTLFinalRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLFinalRevision.Style.Color := clWindow;
      edtTLFinalRevision.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtTLFinalAmount.Style.Color := clWindow;
    edtTLFinalAmount.StyleDisabled.Color := clBtnFace;
    edtTLFinalSquareFoot.Style.Color := clWindow;
    edtTLFinalSquareFoot.StyleDisabled.Color := clBtnFace;
    edtTLFinalMargin.Style.Color := clWindow;
    edtTLFinalMargin.StyleDisabled.Color := clBtnFace;
    edtTLFinalRevision.Style.Color := clWindow;
    edtTLFinalRevision.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmFloorBidSoldFinalized.cbWDFinalClick(Sender: TObject);
begin
  LockDownFinal('Wood');
  if cbWDFinal.Checked then
  begin
    if (Length(edtWDFinalAmount.Text) = 0) then
    begin
      edtWDFinalAmount.Style.Color := $00B3B3FF;
      edtWDFinalAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDFinalAmount.Style.Color := clWindow;
      edtWDFinalAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtWDFinalSquareFoot.Text) = 0) then
    begin
      edtWDFinalSquareFoot.Style.Color := $00B3B3FF;
      edtWDFinalSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDFinalSquareFoot.Style.Color := clWindow;
      edtWDFinalSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtWDFinalMargin.Text) = 0) then
    begin
      edtWDFinalMargin.Style.Color := $00B3B3FF;
      edtWDFinalMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDFinalMargin.Style.Color := clWindow;
      edtWDFinalMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtWDFinalRevision.Text) = 0) then
    begin
      edtWDFinalRevision.Style.Color := $00B3B3FF;
      edtWDFinalRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDFinalRevision.Style.Color := clWindow;
      edtWDFinalRevision.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtWDFinalAmount.Style.Color := clWindow;
    edtWDFinalAmount.StyleDisabled.Color := clBtnFace;
    edtWDFinalSquareFoot.Style.Color := clWindow;
    edtWDFinalSquareFoot.StyleDisabled.Color := clBtnFace;
    edtWDFinalMargin.Style.Color := clWindow;
    edtWDFinalMargin.StyleDisabled.Color := clBtnFace;
    edtWDFinalRevision.Style.Color := clWindow;
    edtWDFinalRevision.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmFloorBidSoldFinalized.cbSSBidClick(Sender: TObject);
begin
  LockDownBid('SolidSurface');

  if cbSSBid.Checked then
  begin
    if (Length(edtSSBidSentAmount.Text) = 0) then
    begin
      edtSSBidSentAmount.Style.Color := $00B3B3FF;
      edtSSBidSentAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSBidSentAmount.Style.Color := clWindow;
      edtSSBidSentAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtSSBidSquareFoot.Text) = 0) then
    begin
      edtSSBidSquareFoot.Style.Color := $00B3B3FF;
      edtSSBidSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSBidSquareFoot.Style.Color := clWindow;
      edtSSBidSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtSSBidMargin.Text) = 0) then
    begin
      edtSSBidMargin.Style.Color := $00B3B3FF;
      edtSSBidMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSBidMargin.Style.Color := clWindow;
      edtSSBidMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtSSBidRevision.Text) = 0) then
    begin
      edtSSBidRevision.Style.Color := $00B3B3FF;
      edtSSBidRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSBidRevision.Style.Color := clWindow;
      edtSSBidRevision.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtSSCompleteDate.Text) = 0) then
    begin
      edtSSCompleteDate.Style.Color := $00B3B3FF;
      edtSSCompleteDate.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSCompleteDate.Style.Color := clWindow;
      edtSSCompleteDate.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtSSBidSentAmount.Style.Color := clWindow;
    edtSSBidSentAmount.StyleDisabled.Color := clBtnFace;
    edtSSBidSquareFoot.Style.Color := clWindow;
    edtSSBidSquareFoot.StyleDisabled.Color := clBtnFace;
    edtSSBidMargin.Style.Color := clWindow;
    edtSSBidMargin.StyleDisabled.Color := clBtnFace;
    edtSSBidRevision.Style.Color := clWindow;
    edtSSBidRevision.StyleDisabled.Color := clBtnFace;
    edtSSCompleteDate.Style.Color := clWindow;
    edtSSCompleteDate.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmFloorBidSoldFinalized.cbSSFinalClick(Sender: TObject);
begin
  LockDownFinal('SolidSurface');
  if cbSSFinal.Checked then
  begin
    if (Length(edtSSFinalAmount.Text) = 0) then
    begin
      edtSSFinalAmount.Style.Color := $00B3B3FF;
      edtSSFinalAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSFinalAmount.Style.Color := clWindow;
      edtSSFinalAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtSSFinalSquareFoot.Text) = 0) then
    begin
      edtSSFinalSquareFoot.Style.Color := $00B3B3FF;
      edtSSFinalSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSFinalSquareFoot.Style.Color := clWindow;
      edtSSFinalSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtSSFinalMargin.Text) = 0) then
    begin
      edtSSFinalMargin.Style.Color := $00B3B3FF;
      edtSSFinalMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSFinalMargin.Style.Color := clWindow;
      edtSSFinalMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtSSFinalRevision.Text) = 0) then
    begin
      edtSSFinalRevision.Style.Color := $00B3B3FF;
      edtSSFinalRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSFinalRevision.Style.Color := clWindow;
      edtSSFinalRevision.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtSSFinalAmount.Style.Color := clWindow;
    edtSSFinalAmount.StyleDisabled.Color := clBtnFace;
    edtSSFinalSquareFoot.Style.Color := clWindow;
    edtSSFinalSquareFoot.StyleDisabled.Color := clBtnFace;
    edtSSFinalMargin.Style.Color := clWindow;
    edtSSFinalMargin.StyleDisabled.Color := clBtnFace;
    edtSSFinalRevision.Style.Color := clWindow;
    edtSSFinalRevision.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmFloorBidSoldFinalized.cbSSSoldClick(Sender: TObject);
begin
  LockDownSold('SolidSurface');
  if cbSSSold.Checked then
  begin
    if (Length(edtSSSoldAmount.Text) = 0) then
    begin
      edtSSSoldAmount.Style.Color := $00B3B3FF;
      edtSSSoldAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSSoldAmount.Style.Color := clWindow;
      edtSSSoldAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtSSSoldSquareFoot.Text) = 0) then
    begin
      edtSSSoldSquareFoot.Style.Color := $00B3B3FF;
      edtSSSoldSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSSoldSquareFoot.Style.Color := clWindow;
      edtSSSoldSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtSSSoldMargin.Text) = 0) then
    begin
      edtSSSoldMargin.Style.Color := $00B3B3FF;
      edtSSSoldMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSSoldMargin.Style.Color := clWindow;
      edtSSSoldMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtSSSoldRevision.Text) = 0) then
    begin
      edtSSSoldRevision.Style.Color := $00B3B3FF;
      edtSSSoldRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtSSSoldRevision.Style.Color := clWindow;
      edtSSSoldRevision.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtSSSoldAmount.Style.Color := clWindow;
    edtSSSoldAmount.StyleDisabled.Color := clBtnFace;
    edtSSSoldSquareFoot.Style.Color := clWindow;
    edtSSSoldSquareFoot.StyleDisabled.Color := clBtnFace;
    edtSSSoldMargin.Style.Color := clWindow;
    edtSSSoldMargin.StyleDisabled.Color := clBtnFace;
    edtSSSoldRevision.Style.Color := clWindow;
    edtSSSoldRevision.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmFloorBidSoldFinalized.cbCPSoldClick(Sender: TObject);
begin
  LockDownSold('Carpet');
  if cbCPSold.Checked then
  begin
    if (Length(edtCPSoldAmount.Text) = 0) then
    begin
      edtCPSoldAmount.Style.Color := $00B3B3FF;
      edtCPSoldAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPSoldAmount.Style.Color := clWindow;
      edtCPSoldAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtCPSoldSquareFoot.Text) = 0) then
    begin
      edtCPSoldSquareFoot.Style.Color := $00B3B3FF;
      edtCPSoldSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPSoldSquareFoot.Style.Color := clWindow;
      edtCPSoldSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtCPSoldMargin.Text) = 0) then
    begin
      edtCPSoldMargin.Style.Color := $00B3B3FF;
      edtCPSoldMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPSoldMargin.Style.Color := clWindow;
      edtCPSoldMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtCPSoldRevision.Text) = 0) then
    begin
      edtCPSoldRevision.Style.Color := $00B3B3FF;
      edtCPSoldRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtCPSoldRevision.Style.Color := clWindow;
      edtCPSoldRevision.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtCPSoldAmount.Style.Color := clWindow;
    edtCPSoldAmount.StyleDisabled.Color := clBtnFace;
    edtCPSoldSquareFoot.Style.Color := clWindow;
    edtCPSoldSquareFoot.StyleDisabled.Color := clBtnFace;
    edtCPSoldMargin.Style.Color := clWindow;
    edtCPSoldMargin.StyleDisabled.Color := clBtnFace;
    edtCPSoldRevision.Style.Color := clWindow;
    edtCPSoldRevision.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmFloorBidSoldFinalized.cbTLSoldClick(Sender: TObject);
begin
  LockDownSold('Tile');
  if cbTLSold.Checked then
  begin
    if (Length(edtTLSoldAmount.Text) = 0) then
    begin
      edtTLSoldAmount.Style.Color := $00B3B3FF;
      edtTLSoldAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLSoldAmount.Style.Color := clWindow;
      edtTLSoldAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtTLSoldSquareFoot.Text) = 0) then
    begin
      edtTLSoldSquareFoot.Style.Color := $00B3B3FF;
      edtTLSoldSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLSoldSquareFoot.Style.Color := clWindow;
      edtTLSoldSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtTLSoldMargin.Text) = 0) then
    begin
      edtTLSoldMargin.Style.Color := $00B3B3FF;
      edtTLSoldMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLSoldMargin.Style.Color := clWindow;
      edtTLSoldMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtTLSoldRevision.Text) = 0) then
    begin
      edtTLSoldRevision.Style.Color := $00B3B3FF;
      edtTLSoldRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtTLSoldRevision.Style.Color := clWindow;
      edtTLSoldRevision.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtTLSoldAmount.Style.Color := clWindow;
    edtTLSoldAmount.StyleDisabled.Color := clBtnFace;
    edtTLSoldSquareFoot.Style.Color := clWindow;
    edtTLSoldSquareFoot.StyleDisabled.Color := clBtnFace;
    edtTLSoldMargin.Style.Color := clWindow;
    edtTLSoldMargin.StyleDisabled.Color := clBtnFace;
    edtTLSoldRevision.Style.Color := clWindow;
    edtTLSoldRevision.StyleDisabled.Color := clBtnFace;
  end;
end;

procedure TfrmFloorBidSoldFinalized.cbWDSoldClick(Sender: TObject);
begin
  LockDownSold('Wood');
  if cbWDSold.Checked then
  begin
    if (Length(edtWDSoldAmount.Text) = 0) then
    begin
      edtWDSoldAmount.Style.Color := $00B3B3FF;
      edtWDSoldAmount.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDSoldAmount.Style.Color := clWindow;
      edtWDSoldAmount.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtWDSoldSquareFoot.Text) = 0) then
    begin
      edtWDSoldSquareFoot.Style.Color := $00B3B3FF;
      edtWDSoldSquareFoot.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDSoldSquareFoot.Style.Color := clWindow;
      edtWDSoldSquareFoot.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtWDSoldMargin.Text) = 0) then
    begin
      edtWDSoldMargin.Style.Color := $00B3B3FF;
      edtWDSoldMargin.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDSoldMargin.Style.Color := clWindow;
      edtWDSoldMargin.StyleDisabled.Color := clBtnFace;
    end;

    if (Length(edtWDSoldRevision.Text) = 0) then
    begin
      edtWDSoldRevision.Style.Color := $00B3B3FF;
      edtWDSoldRevision.StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      edtWDSoldRevision.Style.Color := clWindow;
      edtWDSoldRevision.StyleDisabled.Color := clBtnFace;
    end;
  end
  else
  begin
    edtWDSoldAmount.Style.Color := clWindow;
    edtWDSoldAmount.StyleDisabled.Color := clBtnFace;
    edtWDSoldSquareFoot.Style.Color := clWindow;
    edtWDSoldSquareFoot.StyleDisabled.Color := clBtnFace;
    edtWDSoldMargin.Style.Color := clWindow;
    edtWDSoldMargin.StyleDisabled.Color := clBtnFace;
    edtWDSoldRevision.Style.Color := clWindow;
    edtWDSoldRevision.StyleDisabled.Color := clBtnFace;
  end;
end;

function TfrmFloorBidSoldFinalized.CurrentFLPriceScheduleID: integer;
begin
  Result := 0;
  qryFLCurrentPriceSchedule.Close;
  qryFLCurrentPriceSchedule.Open;
  if qryFLCurrentPriceSchedule.RecordCount = 1 then
    Result := qryFLCurrentPriceSchedule.FieldByName('ID').AsInteger;
  qryFLCurrentPriceSchedule.Close;
end;

function TfrmFloorBidSoldFinalized.CurrentSSPriceScheduleID: integer;
begin
  Result := 0;
  qrySSCurrentPriceSchedule.Close;
  qrySSCurrentPriceSchedule.Open;
  if qrySSCurrentPriceSchedule.RecordCount = 1 then
    Result := qrySSCurrentPriceSchedule.FieldByName('ID').AsInteger;
  qrySSCurrentPriceSchedule.Close;
end;

procedure TfrmFloorBidSoldFinalized.Save;
begin
  if datTile.State in [dsEdit, dsInsert] then datTile.Post;
  if datWood.State in [dsEdit, dsInsert] then datWood.Post;
  if datCarpet.State in [dsEdit, dsInsert] then datCarpet.Post;
  if datFloor.State in [dsEdit, dsInsert] then datFloor.Post;
  if datSolidSurface.State in [dsEdit, dsInsert] then datSolidSurface.Post;

  cmdProductLineBids.Parameters.ParamByName('JobID').Value := FJobID;
  cmdProductLineBids.Parameters.ParamByName('TileBidAmount').Value := datTile.FieldByName('BidSent_Amount').AsCurrency;
  cmdProductLineBids.Parameters.ParamByName('WoodBidAmount').Value := datWood.FieldByName('BidSent_Amount').AsCurrency;
  cmdProductLineBids.Parameters.ParamByName('CarpetBidAmount').Value := datCarpet.FieldByName('BidSent_Amount').AsCurrency;
  cmdProductLineBids.Parameters.ParamByName('SolidSurfaceBidAmount').Value := datSolidSurface.FieldByName('BidSent_Amount').AsCurrency;
  cmdProductLineBids.Execute;
end;

procedure TfrmFloorBidSoldFinalized.datCarpetBeforePost(DataSet: TDataSet);
var
  dtDate: TDateTime;
begin
  dtDate := Now - 7;
//  if not(cbCPBid.Checked) then
//  begin
//    DataSet.FieldByName('BidSent_Amount').Clear;
//    DataSet.FieldByName('BidSent_SquareFoot').Clear;
//    DataSet.FieldByName('BidSent_Margin').Clear;
//    DataSet.FieldByName('BidSent_Revision').Clear;
//    DataSet.FieldByName('BidSent_Date').Clear;
//    DataSet.FieldByName('BidSent_By').Clear;
//  end;
//
//  if not(cbCPSold.Checked) then
//  begin
//    DataSet.FieldByName('Sold_Amount').Clear;
//    DataSet.FieldByName('Sold_SquareFoot').Clear;
//    DataSet.FieldByName('Sold_Margin').Clear;
//    DataSet.FieldByName('Sold_Revision').Clear;
//    DataSet.FieldByName('Sold_Date').Clear;
//    DataSet.FieldByName('Sold_By').Clear;
//  end;
//
//  if not(cbCPFinal.Checked) then
//  begin
//    DataSet.FieldByName('Finalized_Amount').Clear;
//    DataSet.FieldByName('Finalized_SquareFoot').Clear;
//    DataSet.FieldByName('Finalized_Margin').Clear;
//    DataSet.FieldByName('Finalized_Revision').Clear;
//    DataSet.FieldByName('Finalized_Date').Clear;
//    DataSet.FieldByName('Finalized_By').Clear;
//  end;

  if cbCPBid.Checked then
  begin
    if DataSet.FieldByName('BidSent_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Carpet Bid Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('BidSent_Margin').IsNull then
    begin
      MessageDlg('Must enter Carpet Bid Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('BidSent_Revision').IsNull then
    begin
      MessageDlg('Must enter Carpet Bid Revision #.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Complete_Date').IsNull then
    begin
      MessageDlg('Must enter Carpet Complete Date.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if cbCPSold.Checked then
  begin
    if DataSet.FieldByName('Sold_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Carpet Sold Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Sold_Margin').IsNull then
    begin
      MessageDlg('Must enter Carpet Sold Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Sold_Revision').IsNull then
    begin
      MessageDlg('Must enter Carpet Sold Revision #.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if cbCPFinal.Checked then
  begin
    if not(DataSet.FieldByName('Finalized_Date').IsNull)  then
    begin
      if (DataSet.FieldByName('Finalized_Date').AsDateTime < dtDate) or
          (DataSet.FieldByName('Finalized_Date').AsDateTime > Now) then
      begin
        MessageDlg('Carpet Finalized date can only be 7 days in the past.', mtError, [mbOK], 0);
        Abort;
      end;
    end;

    if DataSet.FieldByName('Finalized_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Carpet Finalized Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Finalized_Margin').IsNull then
    begin
      MessageDlg('Must enter Carpet Finalized Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Finalized_Revision').IsNull then
    begin
      MessageDlg('Must enter Carpet Finalized Revision #.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if Int(edtCPBidSentDate.Date) = 0 then DataSet.FieldByName('BidSent_Date').Clear;
  if Int(edtCPSoldDate.Date) = 0 then DataSet.FieldByName('Sold_Date').Clear;
  if Int(edtCPFinalDate.Date) = 0 then DataSet.FieldByName('Finalized_Date').Clear;
end;

function TfrmFloorBidSoldFinalized.DateBackDated(
  const aDate: TDateTime): Boolean;
begin
  Result := aDate < Date;
end;

procedure TfrmFloorBidSoldFinalized.datMeasureNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductID').AsInteger := FJobID;
  DataSet.FieldByName('ProductLineID').AsInteger := 1;
end;

procedure TfrmFloorBidSoldFinalized.datSolidSurfaceBeforePost(
  DataSet: TDataSet);
var
  dtDate: TDateTime;
begin
  dtDate := Now - 7;
//  if not(cbSSBid.Checked) then
//  begin
//    DataSet.FieldByName('BidSent_Amount').Clear;
//    DataSet.FieldByName('BidSent_SquareFoot').Clear;
//    DataSet.FieldByName('BidSent_Margin').Clear;
//    DataSet.FieldByName('BidSent_Revision').Clear;
//    DataSet.FieldByName('BidSent_Date').Clear;
//    DataSet.FieldByName('BidSent_By').Clear;
//  end;
//
//  if not(cbSSSold.Checked) then
//  begin
//    DataSet.FieldByName('Sold_Amount').Clear;
//    DataSet.FieldByName('Sold_SquareFoot').Clear;
//    DataSet.FieldByName('Sold_Margin').Clear;
//    DataSet.FieldByName('Sold_Revision').Clear;
//    DataSet.FieldByName('Sold_Date').Clear;
//    DataSet.FieldByName('Sold_By').Clear;
//  end;
//
//  if not(cbSSFinal.Checked) then
//  begin
//    DataSet.FieldByName('Finalized_Amount').Clear;
//    DataSet.FieldByName('Finalized_SquareFoot').Clear;
//    DataSet.FieldByName('Finalized_Margin').Clear;
//    DataSet.FieldByName('Finalized_Revision').Clear;
//    DataSet.FieldByName('Finalized_Date').Clear;
//    DataSet.FieldByName('Finalized_By').Clear;
//  end;

  if cbSSBid.Checked then
  begin
    if DataSet.FieldByName('BidSent_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Solid Surface Bid Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('BidSent_Margin').IsNull then
    begin
      MessageDlg('Must enter Solid Surface Bid Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('BidSent_Revision').IsNull then
    begin
      MessageDlg('Must enter Solid Surface Bid Revision #.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Complete_Date').IsNull then
    begin
      MessageDlg('Must enter Solid Surface Complete Date.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if cbSSSold.Checked then
  begin
    if DataSet.FieldByName('Sold_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Solid Surface Sold Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Sold_Margin').IsNull then
    begin
      MessageDlg('Must enter Solid Surface Sold Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Sold_Revision').IsNull then
    begin
      MessageDlg('Must enter Solid Surface Sold Revision #.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if cbSSFinal.Checked then
  begin
    if not(DataSet.FieldByName('Finalized_Date').IsNull)  then
    begin
      if (DataSet.FieldByName('Finalized_Date').AsDateTime < dtDate) or
          (DataSet.FieldByName('Finalized_Date').AsDateTime > Now) then
      begin
        MessageDlg('Solid Surface Finalized date can only be 7 days in the past.', mtError, [mbOK], 0);
        Abort;
      end;
    end;

    if DataSet.FieldByName('Finalized_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Solid Surface Finalized Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Finalized_Margin').IsNull then
    begin
      MessageDlg('Must enter Solid Surface Finalized Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Finalized_Revision').IsNull then
    begin
      MessageDlg('Must enter Solid Surface Finalized Revision #.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if Int(edtSSBidSentDate.Date) = 0 then DataSet.FieldByName('BidSent_Date').Clear;
  if Int(edtSSSoldDate.Date) = 0 then DataSet.FieldByName('Sold_Date').Clear;
  if Int(edtSSFinalDate.Date) = 0 then DataSet.FieldByName('Finalized_Date').Clear;
end;

procedure TfrmFloorBidSoldFinalized.datSolidSurfaceNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('AccountManagerID').AsInteger := qryJobInfo.FieldByName('AccountManagerID').AsInteger;
  DataSet.FieldByName('SalesRep').AsString := datFloor.FieldByName('SalesRep').AsString;
//  DataSet.FieldByName('PriceScheduleID').AsInteger := CurrentSSPriceScheduleID();
end;

procedure TfrmFloorBidSoldFinalized.datTileBeforePost(DataSet: TDataSet);
var
  dtDate: TDateTime;
begin
  dtDate := Now - 7;
//  if not(cbTLBid.Checked) then
//  begin
//    DataSet.FieldByName('BidSent_Amount').Clear;
//    DataSet.FieldByName('BidSent_SquareFoot').Clear;
//    DataSet.FieldByName('BidSent_Margin').Clear;
//    DataSet.FieldByName('BidSent_Revision').Clear;
//    DataSet.FieldByName('BidSent_Date').Clear;
//    DataSet.FieldByName('BidSent_By').Clear;
//  end;
//
//  if not(cbTLSold.Checked) then
//  begin
//    DataSet.FieldByName('Sold_Amount').Clear;
//    DataSet.FieldByName('Sold_SquareFoot').Clear;
//    DataSet.FieldByName('Sold_Margin').Clear;
//    DataSet.FieldByName('Sold_Revision').Clear;
//    DataSet.FieldByName('Sold_Date').Clear;
//    DataSet.FieldByName('Sold_By').Clear;
//  end;
//
//  if not(cbTLFinal.Checked) then
//  begin
//    DataSet.FieldByName('Finalized_Amount').Clear;
//    DataSet.FieldByName('Finalized_SquareFoot').Clear;
//    DataSet.FieldByName('Finalized_Margin').Clear;
//    DataSet.FieldByName('Finalized_Revision').Clear;
//    DataSet.FieldByName('Finalized_Date').Clear;
//    DataSet.FieldByName('Finalized_By').Clear;
//  end;

  if cbTLBid.Checked then
  begin
    if DataSet.FieldByName('BidSent_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Tile Bid Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('BidSent_Margin').IsNull then
    begin
      MessageDlg('Must enter Tile Bid Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('BidSent_Revision').IsNull then
    begin
      MessageDlg('Must enter Tile Bid Revision #.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Complete_Date').IsNull then
    begin
      MessageDlg('Must enter Tile Complete Date.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if cbTLSold.Checked then
  begin
    if DataSet.FieldByName('Sold_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Tile Sold Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Sold_Margin').IsNull then
    begin
      MessageDlg('Must enter Tile Sold Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Sold_Revision').IsNull then
    begin
      MessageDlg('Must enter Tile Sold Revision #.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if cbTLFinal.Checked then
  begin
    if not(DataSet.FieldByName('Finalized_Date').IsNull)  then
    begin
      if (DataSet.FieldByName('Finalized_Date').AsDateTime < dtDate) or
          (DataSet.FieldByName('Finalized_Date').AsDateTime > Now) then
      begin
        MessageDlg('Tile Finalized date can only be 7 days in the past.', mtError, [mbOK], 0);
        Abort;
      end;
    end;

    if DataSet.FieldByName('Finalized_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Tile Finalized Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Finalized_Margin').IsNull then
    begin
      MessageDlg('Must enter Tile Finalized Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Finalized_Revision').IsNull then
    begin
      MessageDlg('Must enter Tile Finalized Revision #.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if Int(edtTLBidSentDate.Date) = 0 then DataSet.FieldByName('BidSent_Date').Clear;
  if Int(edtTLSoldDate.Date) = 0 then DataSet.FieldByName('Sold_Date').Clear;
  if Int(edtTLFinalDate.Date) = 0 then DataSet.FieldByName('Finalized_Date').Clear;
end;

procedure TfrmFloorBidSoldFinalized.datTileNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('AccountManagerID').AsInteger := qryJobInfo.FieldByName('AccountManagerID').AsInteger;
  DataSet.FieldByName('SalesRep').AsString := datFloor.FieldByName('SalesRep').AsString;
  DataSet.FieldByName('PriceScheduleID').AsInteger := CurrentFLPriceScheduleID();
end;

procedure TfrmFloorBidSoldFinalized.datWoodBeforePost(DataSet: TDataSet);
var
  dtDate: TDateTime;
begin
  dtDate := Now - 7;
//  if not(cbWDBid.Checked) then
//  begin
//    DataSet.FieldByName('BidSent_Amount').Clear;
//    DataSet.FieldByName('BidSent_SquareFoot').Clear;
//    DataSet.FieldByName('BidSent_Margin').Clear;
//    DataSet.FieldByName('BidSent_Revision').Clear;
//    DataSet.FieldByName('BidSent_Date').Clear;
//    DataSet.FieldByName('BidSent_By').Clear;
//  end;
//
//  if not(cbWDSold.Checked) then
//  begin
//    DataSet.FieldByName('Sold_Amount').Clear;
//    DataSet.FieldByName('Sold_SquareFoot').Clear;
//    DataSet.FieldByName('Sold_Margin').Clear;
//    DataSet.FieldByName('Sold_Revision').Clear;
//    DataSet.FieldByName('Sold_Date').Clear;
//    DataSet.FieldByName('Sold_By').Clear;
//  end;
//
//  if not(cbWDFinal.Checked) then
//  begin
//    DataSet.FieldByName('Finalized_Amount').Clear;
//    DataSet.FieldByName('Finalized_SquareFoot').Clear;
//    DataSet.FieldByName('Finalized_Margin').Clear;
//    DataSet.FieldByName('Finalized_Revision').Clear;
//    DataSet.FieldByName('Finalized_Date').Clear;
//    DataSet.FieldByName('Finalized_By').Clear;
//  end;

  if cbWDBid.Checked then
  begin
    if DataSet.FieldByName('BidSent_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Wood Bid Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('BidSent_Margin').IsNull then
    begin
      MessageDlg('Must enter Wood Bid Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('BidSent_Revision').IsNull then
    begin
      MessageDlg('Must enter Wood Bid Revision #.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Complete_Date').IsNull then
    begin
      MessageDlg('Must enter Wood Complete Date.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if cbWDSold.Checked then
  begin
    if DataSet.FieldByName('Sold_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Wood Sold Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Sold_Margin').IsNull then
    begin
      MessageDlg('Must enter Wood Sold Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Sold_Revision').IsNull then
    begin
      MessageDlg('Must enter Wood Sold Revision #.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if cbWDFinal.Checked then
  begin
    if not(DataSet.FieldByName('Finalized_Date').IsNull)  then
    begin
      if (DataSet.FieldByName('Finalized_Date').AsDateTime < dtDate) or
          (DataSet.FieldByName('Finalized_Date').AsDateTime > Now) then
      begin
        MessageDlg('Wood Finalized date can only be 7 days in the past.', mtError, [mbOK], 0);
        Abort;
      end;
    end;

    if DataSet.FieldByName('Finalized_SquareFoot').IsNull then
    begin
      MessageDlg('Must enter Wood Finalized Square Foot.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Finalized_Margin').IsNull then
    begin
      MessageDlg('Must enter Wood Finalized Margin.', mtError, [mbOK], 0);
      Abort;
    end;

    if DataSet.FieldByName('Finalized_Revision').IsNull then
    begin
      MessageDlg('Must enter Wood Finalized Revision #.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if Int(edtWDBidSentDate.Date) = 0 then DataSet.FieldByName('BidSent_Date').Clear;
  if Int(edtWDSoldDate.Date) = 0 then DataSet.FieldByName('Sold_Date').Clear;
  if Int(edtWDFinalDate.Date) = 0 then DataSet.FieldByName('Finalized_Date').Clear;
end;

procedure TfrmFloorBidSoldFinalized.edtSSCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('Complete_By').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('Complete_By').AsString := FUserID;
  end;
end;

procedure TfrmFloorBidSoldFinalized.edtSSCompleteDatePropertiesValidate(
  Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
  var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TfrmFloorBidSoldFinalized.edtTLBidSentAmountPropertiesChange(
  Sender: TObject);
begin
  if (Sender AS TcxDBCurrencyEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if (Length((Sender AS TcxDBCurrencyEdit).Text) = 0) then
    begin
      (Sender AS TcxDBCurrencyEdit).Style.Color := $00B3B3FF;
      (Sender AS TcxDBCurrencyEdit).StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      (Sender AS TcxDBCurrencyEdit).Style.Color := clWindow;
      (Sender AS TcxDBCurrencyEdit).StyleDisabled.Color := clBtnFace;
    end;
  end;
end;

procedure TfrmFloorBidSoldFinalized.edtTLFinalAmountPropertiesChange(
  Sender: TObject);
begin
 if (Sender AS TcxDBCurrencyEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBCurrencyEdit).Text) = 0 then
    begin
      (Sender AS TcxDBCurrencyEdit).DataBinding.DataSource.DataSet.FieldByName('Finalized_By').Clear;
      (Sender AS TcxDBCurrencyEdit).DataBinding.DataSource.DataSet.FieldByName('Finalized_Date').Clear;
    end
    else
    begin
      (Sender AS TcxDBCurrencyEdit).DataBinding.DataSource.DataSet.FieldByName('Finalized_By').AsString := FUserID;
      (Sender AS TcxDBCurrencyEdit).DataBinding.DataSource.DataSet.FieldByName('Finalized_Date').AsDateTime := Now;
    end;

    if (Length((Sender AS TcxDBCurrencyEdit).Text) = 0) then
    begin
      (Sender AS TcxDBCurrencyEdit).Style.Color := $00B3B3FF;
      (Sender AS TcxDBCurrencyEdit).StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      (Sender AS TcxDBCurrencyEdit).Style.Color := clWindow;
      (Sender AS TcxDBCurrencyEdit).StyleDisabled.Color := clBtnFace;
    end;
  end;
end;

procedure TfrmFloorBidSoldFinalized.edtTLSoldAmountPropertiesChange(
  Sender: TObject);
begin
  if (Sender AS TcxDBCurrencyEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBCurrencyEdit).Text) = 0 then
    begin
      (Sender AS TcxDBCurrencyEdit).DataBinding.DataSource.DataSet.FieldByName('Sold_By').Clear;
      (Sender AS TcxDBCurrencyEdit).DataBinding.DataSource.DataSet.FieldByName('Sold_Date').Clear;
    end
    else
    begin
      (Sender AS TcxDBCurrencyEdit).DataBinding.DataSource.DataSet.FieldByName('Sold_By').AsString := FUserID;
      (Sender AS TcxDBCurrencyEdit).DataBinding.DataSource.DataSet.FieldByName('Sold_Date').AsDateTime := Now;
    end;

    if (Length((Sender AS TcxDBCurrencyEdit).Text) = 0) then
    begin
      (Sender AS TcxDBCurrencyEdit).Style.Color := $00B3B3FF;
      (Sender AS TcxDBCurrencyEdit).StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      (Sender AS TcxDBCurrencyEdit).Style.Color := clWindow;
      (Sender AS TcxDBCurrencyEdit).StyleDisabled.Color := clBtnFace;
    end;
  end;
end;

procedure TfrmFloorBidSoldFinalized.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datFloor.State in [dsEdit, dsInsert]) or
      (datTile.State in [dsEdit, dsInsert]) or
       (datWood.State in [dsEdit, dsInsert]) or
        (datCarpet.State in [dsEdit, dsInsert]) or
         (datSolidSurface.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      Save;
    end
    else
    begin
      datTile.Cancel;
      datWood.Cancel;
      datCarpet.Cancel;
      datFloor.Cancel;
      datSolidSurface.Cancel;
    end;
  end;
end;

procedure TfrmFloorBidSoldFinalized.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;

  qryFLPriceschedule.Close;
  qryFLPriceschedule.Open;
  qrySSPriceschedule.Close;
  qrySSPriceschedule.Open;

  btnSilver.Enabled := False;
  btnGold.Enabled := False;

  qrySilverGold.Close;
  qrySilverGold.Parameters.ParamByName('UserID').Value := FUserID;
  qrySilverGold.Open;
  if qrySilverGold.RecordCount = 1 then
  begin
    btnSilver.Enabled := qrySilverGold.FieldByName('AllowPLSilver').AsBoolean;
    btnGold.Enabled :=  qrySilverGold.FieldByName('AllowPLGold').AsBoolean;
  end;
  qrySilverGold.Close;

  if ShowBid then pnlFLBid.Caption := pnlFLBid.Caption +'*';
  if ShowSold then pnlFLSold.Caption := pnlFLSold.Caption +'*';
  if ShowFinalized then pnlFLFinal.Caption := pnlFLFinal.Caption +'*';

  GetJobInfo(FJobID);
  GetProducts;
end;

procedure TfrmFloorBidSoldFinalized.GetCarpetInfo(const aJobID: integer);
begin
  datCarpet.Close;
  datCarpet.Parameters.ParamByName('JobID').Value := FJobID;
  datCarpet.Open;
  FHasCarpet := datCarpet.RecordCount = 1;
  FHasCarpetBid := (datCarpet.RecordCount = 1) and not(datCarpet.FieldByName('BidSent_Date').IsNull);
  FHasCarpetSold := (datCarpet.RecordCount = 1) and not(datCarpet.FieldByName('Sold_Date').IsNull);
  FHasCarpetFinal := (datCarpet.RecordCount = 1) and not(datCarpet.FieldByName('Finalized_Date').IsNull);
  FIsCarpetClosed := (datCarpet.RecordCount = 1) and not(datCarpet.FieldByName('LostBid_Date').IsNull);

  LockDownBid('Carpet');
  LockDownSold('Carpet');
  LockDownFinal('Carpet');

  lbCPBidClosed.Visible := FIsCarpetClosed;
  lbCPSoldClosed.Visible := FIsCarpetClosed;
  lbCPFinalClosed.Visible := FIsCarpetClosed;
end;

procedure TfrmFloorBidSoldFinalized.GetFloorInfo(const aJobID: integer);
begin
  datFloor.Close;
  datFloor.Parameters.ParamByName('JobID').Value := FJobID;
  datFloor.Open;

  LockDownBid('Floor');
end;

procedure TfrmFloorBidSoldFinalized.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;

  FProduction := qryJobInfo.FieldByName('Sales_Initial').AsString = 'PD';
end;

procedure TfrmFloorBidSoldFinalized.GetTileInfo(const aJobID: integer);
begin
  datTile.Close;
  datTile.Parameters.ParamByName('JobID').Value := FJobID;
  datTile.Open;
  FHasTile := datTile.RecordCount = 1;
  FHasTileBid   := (datTile.RecordCount = 1) and not(datTile.FieldByName('BidSent_Date').IsNull);
  FHasTileSold  := (datTile.RecordCount = 1) and not(datTile.FieldByName('Sold_Date').IsNull);
  FHasTileFinal := (datTile.RecordCount = 1) and not(datTile.FieldByName('Finalized_Date').IsNull);
  FIsTileClosed := (datTile.RecordCount = 1) and not(datTile.FieldByName('LostBid_Date').IsNull);

  LockDownBid('Tile');
  LockDownSold('Tile');
  LockDownFinal('Tile');

  lbTLBidClosed.Visible := FIsTileClosed;
  lbTLSoldClosed.Visible := FIsTileClosed;
  lbTLFinalClosed.Visible := FIsTileClosed;
end;

procedure TfrmFloorBidSoldFinalized.GetWoodInfo(const aJobID: integer);
begin
  datWood.Close;
  datWood.Parameters.ParamByName('JobID').Value := FJobID;
  datWood.Open;
  FHasWood := datWood.RecordCount = 1;
  FHasWoodBid := (datWood.RecordCount = 1) and not(datWood.FieldByName('BidSent_Date').IsNull);
  FHasWoodSold := (datWood.RecordCount = 1) and not(datWood.FieldByName('Sold_Date').IsNull);
  FHasWoodFinal := (datWood.RecordCount = 1) and not(datWood.FieldByName('Finalized_Date').IsNull);
  FIsWoodClosed := (datWood.RecordCount = 1) and not(datWood.FieldByName('LostBid_Date').IsNull);

  LockDownBid('Wood');
  LockDownSold('Wood');
  LockDownFinal('Wood');

  lbWDBidClosed.Visible := FIsWoodClosed;
  lbWDSoldClosed.Visible := FIsWoodClosed;
  lbWDFinalClosed.Visible := FIsWoodClosed;
end;

procedure TfrmFloorBidSoldFinalized.LockDownBid(const aFloorType: String);
begin
  if (aFloorType = 'SolidSurface') then
  begin
    cbSSBid.Enabled := not(FIsSolidSurfaceClosed) and (FHasSolidSurface) and (not(FHasSolidSurfaceBid) or btnGold.Down);
    edtSSBidSentAmount.Enabled := cbSSBid.Checked;
    edtSSBidSquareFoot.Enabled := cbSSBid.Checked;
    edtSSBidMargin.Enabled := cbSSBid.Checked;
    edtSSBidRevision.Enabled := cbSSBid.Checked;
    edtSSCompleteDate.Enabled := cbSSBid.Checked;
  end;

  if (aFloorType = 'Tile') then
  begin
    cbTLBid.Enabled := not(FIsTileClosed) and (FHasTile) and (not(FHasTileBid) or btnGold.Down);
    edtTLBidSentAmount.Enabled := cbTLBid.Checked;
    edtTLBidSquareFoot.Enabled := cbTLBid.Checked;
    edtTLBidMargin.Enabled := cbTLBid.Checked;
    edtTLBidRevision.Enabled := cbTLBid.Checked;
    edtTLCompleteDate.Enabled := cbTLBid.Checked;
  end;

  if (aFloorType = 'Wood') then
  begin
    cbWDBid.Enabled := not(FIsWoodClosed) and (FHasWood) and (not(FHasWoodBid) or btnGold.Down);
    edtWDBidSentAmount.Enabled := cbWDBid.Checked;
    edtWDBidSquareFoot.Enabled := cbWDBid.Checked;
    edtWDBidMargin.Enabled := cbWDBid.Checked;
    edtWDBidRevision.Enabled := cbWDBid.Checked;
    edtWDCompleteDate.Enabled := cbWDBid.Checked;
  end;

  if (aFloorType = 'Carpet') then
  begin
    cbCPBid.Enabled := not(FIsCarpetClosed) and (FHasCarpet) and (not(FHasCarpetBid) or btnGold.Down);
    edtCPBidSentAmount.Enabled := cbCPBid.Checked;
    edtCPBidSquareFoot.Enabled := cbCPBid.Checked;
    edtCPBidMargin.Enabled := cbCPBid.Checked;
    edtCPBidRevision.Enabled := cbCPBid.Checked;
    edtCPCompleteDate.Enabled := cbCPBid.Checked;
  end;
end;

procedure TfrmFloorBidSoldFinalized.LockDownFinal(const aFloorType: String);
begin
  if (aFloorType = 'SolidSurface') then
  begin
    cbSSFinal.Enabled := not(FIsSolidSurfaceClosed) and (FHasSolidSurface) and not(FHasSolidSurfaceFinal) and btnGold.Down;
    edtSSFinalAmount.Enabled := cbSSFinal.Checked;
    edtSSFinalSquareFoot.Enabled := cbSSFinal.Checked;
    edtSSFinalMargin.Enabled := cbSSFinal.Checked;
    edtSSFinalRevision.Enabled := cbSSFinal.Checked;
  end;

  if (aFloorType = 'Tile') then
  begin
    cbTLFinal.Enabled := not(FIsTileClosed) and (FHasTile) and not(FHasTileFinal) and btnGold.Down;
    edtTLFinalAmount.Enabled := cbTLFinal.Checked;
    edtTLFinalSquareFoot.Enabled := cbTLFinal.Checked;
    edtTLFinalMargin.Enabled := cbTLFinal.Checked;
    edtTLFinalRevision.Enabled := cbTLFinal.Checked;
  end;

  if (aFloorType = 'Wood') then
  begin
    cbWDFinal.Enabled := not(FIsWoodClosed) and (FHasWood) and not(FHasWoodFinal) and btnGold.Down;
    edtWDFinalAmount.Enabled := cbWDFinal.Checked;
    edtWDFinalSquareFoot.Enabled := cbWDFinal.Checked;
    edtWDFinalMargin.Enabled := cbWDFinal.Checked;
    edtWDFinalRevision.Enabled := cbWDFinal.Checked;
  end;

  if (aFloorType = 'Carpet') then
  begin
    cbCPFinal.Enabled := not(FIsCarpetClosed) and (FHasCarpet) and not(FHasCarpetFinal) and btnGold.Down;
    edtCPFinalAmount.Enabled := cbCPFinal.Checked;
    edtCPFinalSquareFoot.Enabled := cbCPFinal.Checked;
    edtCPFinalMargin.Enabled := cbCPFinal.Checked;
    edtCPFinalRevision.Enabled := cbCPFinal.Checked;
  end;
end;

procedure TfrmFloorBidSoldFinalized.LockDownSold(const aFloorType: String);
begin
  if (aFloorType = 'SolidSurface') then
  begin
    cbSSSold.Enabled :=
      (not(FIsSolidSurfaceClosed) and (FHasSolidSurface) and (not(FHasSolidSurfaceSold) and (btnSilver.Down or btnGold.Down))) or
      (not(FIsSolidSurfaceClosed) and (FHasSolidSurface) and (FHasSolidSurfaceSold or btnGold.Down));

    edtSSSoldAmount.Enabled := cbSSSold.Checked;
    edtSSSoldSquareFoot.Enabled := cbSSSold.Checked;
    edtSSSoldMargin.Enabled := cbSSSold.Checked;
    edtSSSoldRevision.Enabled := cbSSSold.Checked;
  end;

  if (aFloorType = 'Tile') then
  begin
    cbTLSold.Enabled :=
      (not(FIsTileClosed) and (FHasTile) and (not(FHasTileSold) and (btnSilver.Down or btnGold.Down))) or
      (not(FIsTileClosed) and (FHasTile) and (FHasTileSold or btnGold.Down));

    edtTLSoldAmount.Enabled := cbTLSold.Checked;
    edtTLSoldSquareFoot.Enabled := cbTLSold.Checked;
    edtTLSoldMargin.Enabled := cbTLSold.Checked;
    edtTLSoldRevision.Enabled := cbTLSold.Checked;
  end;

  if (aFloorType = 'Wood') then
  begin
    cbWDSold.Enabled :=
      (not(FIsWoodClosed) and (FHasWood) and (not(FHasWoodSold) and (btnSilver.Down or btnGold.Down))) or
      (not(FIsWoodClosed) and (FHasWood) and (FHasWoodSold or btnGold.Down));

    edtWDSoldAmount.Enabled := cbWDSold.Checked;
    edtWDSoldSquareFoot.Enabled := cbWDSold.Checked;
    edtWDSoldMargin.Enabled := cbWDSold.Checked;
    edtWDSoldRevision.Enabled := cbWDSold.Checked;
  end;

  if (aFloorType = 'Carpet') then
  begin
    cbCPSold.Enabled :=
      (not(FIsCarpetClosed) and (FHasCarpet) and (not(FHasCarpetSold) and (btnSilver.Down or btnGold.Down))) or
      (not(FIsCarpetClosed) and (FHasCarpet) and (FHasCarpetSold or btnGold.Down));

    edtCPSoldAmount.Enabled := cbCPSold.Checked;
    edtCPSoldSquareFoot.Enabled := cbCPSold.Checked;
    edtCPSoldMargin.Enabled := cbCPSold.Checked;
    edtCPSoldRevision.Enabled := cbCPSold.Checked;
  end;
end;

procedure TfrmFloorBidSoldFinalized.GetProducts;
begin
  FLoading := True;
  GetFloorInfo(FJobID);
  GetTileInfo(FJobID);
  GetWoodInfo(FJobID);
  GetCarpetInfo(FJobID);
  GetSolidSurfaceInfo(FJobID);
  FLoading := False;
end;

procedure TfrmFloorBidSoldFinalized.GetSolidSurfaceInfo(const aJobID: integer);
begin
  datSolidSurface.Close;
  datSolidSurface.Parameters.ParamByName('JobID').Value := FJobID;
  datSolidSurface.Open;

  FHasSolidSurface := datSolidSurface.RecordCount = 1;
  FHasSolidSurfaceBid := (datSolidSurface.RecordCount = 1) and not(datSolidSurface.FieldByName('BidSent_Date').IsNull);
  FHasSolidSurfaceSold := (datSolidSurface.RecordCount = 1) and not(datSolidSurface.FieldByName('Sold_Date').IsNull);
  FHasSolidSurfaceFinal := (datSolidSurface.RecordCount = 1) and not(datSolidSurface.FieldByName('Finalized_Date').IsNull);
  FIsSolidSurfaceClosed := (datSolidSurface.RecordCount = 1) and not(datSolidSurface.FieldByName('LostBid_Date').IsNull);

  LockDownBid('SolidSurface');
  LockDownSold('SolidSurface');
  LockDownFinal('SolidSurface');

  lbSSBidClosed.Visible := FIsSolidSurfaceClosed;
  lbSSSoldClosed.Visible := FIsSolidSurfaceClosed;
  lbSSFinalClosed.Visible := FIsSolidSurfaceClosed;
end;

end.
