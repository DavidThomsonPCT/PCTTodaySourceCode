unit ufrmTimeCardsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.Win.ADODB, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, cxDBData, cxTextEdit,
  cxCurrencyEdit, cxBlobEdit, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxSpinEdit, cxTimeEdit,
  cxDBEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxMaskEdit, cxCalendar, cxCheckBox, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Menus,
  dxScrollbarAnnotations, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxImageComboBox, dxUIAClasses;

type
  TfrmTimeCardsDEF = class(TForm)
    Panel1: TPanel;
    ToolBar1: TToolBar;
    btnNewStatus: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    Splitter1: TSplitter;
    pnlDetails: TJvCaptionPanel;
    grdDetail: TcxGrid;
    tvDetail: TcxGridDBTableView;
    lvDetail: TcxGridLevel;
    datTimeCards: TADODataSet;
    dsTimeCards: TDataSource;
    tvDetailID: TcxGridDBColumn;
    tvDetailSubmittedBy: TcxGridDBColumn;
    tvDetailSubmittedByID: TcxGridDBColumn;
    tvDetailEmployee: TcxGridDBColumn;
    tvDetailEmployeeID: TcxGridDBColumn;
    tvDetailDateWorked: TcxGridDBColumn;
    tvDetailJobNum: TcxGridDBColumn;
    tvDetailJobHours: TcxGridDBColumn;
    tvDetailInstallHours: TcxGridDBColumn;
    tvDetailInstallFixHours: TcxGridDBColumn;
    tvDetailWorkOrderhours: TcxGridDBColumn;
    tvDetailDeliveryHours: TcxGridDBColumn;
    tvDetailTouchUpDetailHours: TcxGridDBColumn;
    tvDetailFieldMeasureHours: TcxGridDBColumn;
    tvDetailTileFloorHours: TcxGridDBColumn;
    tvDetailSolidSurfaceHours: TcxGridDBColumn;
    tvDetailComments: TcxGridDBColumn;
    tvDetailPrevailingWageJob: TcxGridDBColumn;
    tvDetailSubmittedBadgeNumber: TcxGridDBColumn;
    tvDetailEmployeeBadgeNumber: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
  private
    FEmployeeName: String;
    FWorkedDate: TDateTime;
    FID: integer;
    { Private declarations }
  public
    { Public declarations }
    property EmployeeName: String read FEmployeeName write FEmployeeName;
    property WorkedDate: TDateTime read FWorkedDate write FWorkedDate;
    property ID: integer read FID write FID;
  end;

var
  frmTimeCardsDEF: TfrmTimeCardsDEF;

implementation

{$R *.dfm}

uses udmTimeCards;

procedure TfrmTimeCardsDEF.acCancelExecute(Sender: TObject);
begin
  datTimeCards.Cancel;
end;

procedure TfrmTimeCardsDEF.acNewExecute(Sender: TObject);
begin
  datTimeCards.Insert;
end;

procedure TfrmTimeCardsDEF.acSaveExecute(Sender: TObject);
begin
  if datTimeCards.State in [dsEdit, dsInsert] then datTimeCards.Post;
end;

procedure TfrmTimeCardsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datTimeCards.Active and (datTimeCards.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmTimeCardsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datTimeCards.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datTimeCards.State in [dsEdit, dsInsert]) then datTimeCards.Post;
    end
    else
    begin
      datTimeCards.Cancel;
    end;
  end;
end;

procedure TfrmTimeCardsDEF.FormShow(Sender: TObject);
begin
  datTimeCards.Close;
  datTimeCards.Parameters.ParamByName('EmployeeName').Value := FEmployeeName;
  datTimeCards.Parameters.ParamByName('Date').Value := FWorkedDate;
  datTimeCards.Parameters.ParamByName('ID').Value := FID;
  datTimeCards.Open;
end;

end.

