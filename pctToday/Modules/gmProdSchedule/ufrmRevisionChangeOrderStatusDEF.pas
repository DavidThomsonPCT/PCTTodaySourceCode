unit ufrmRevisionChangeOrderStatusDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, dxUIAClasses,
  cxMemo, Data.Win.ADODB, cxDropDownEdit;

type
  TfrmRevisionChangeOrderStatusDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsStatus: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvStatus: TcxGridDBTableView;
    lvStatus: TcxGridLevel;
    grdStatus: TcxGrid;
    tvStatusID: TcxGridDBColumn;
    tvStatusDescription: TcxGridDBColumn;
    datStatus: TADODataSet;
    qryAlreadyExists: TADODataSet;
    tvStatusCOR: TcxGridDBColumn;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datStatusBeforePost(DataSet: TDataSet);
    procedure tvStatusEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvStatusCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FUserID: String;
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmRevisionChangeOrderStatusDEF: TfrmRevisionChangeOrderStatusDEF;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmRevisionChangeOrderStatusDEF.acCancelExecute(Sender: TObject);
begin
  datStatus.Cancel;
  datStatus.CancelUpdates;
end;

procedure TfrmRevisionChangeOrderStatusDEF.acNewExecute(Sender: TObject);
begin
  if datStatus.State in dsEditModes then datStatus.Post;
  datStatus.Insert;
end;

procedure TfrmRevisionChangeOrderStatusDEF.acSaveExecute(Sender: TObject);
begin
  if datStatus.State in dsEditModes then datStatus.Post;
end;

procedure TfrmRevisionChangeOrderStatusDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datStatus.Active and (datStatus.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmRevisionChangeOrderStatusDEF.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.Parameters.ParamByName('Description').Value := aDescription;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmRevisionChangeOrderStatusDEF.datStatusBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Status already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmRevisionChangeOrderStatusDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
end;

procedure TfrmRevisionChangeOrderStatusDEF.FormShow(Sender: TObject);
begin
  datStatus.Close;
  datStatus.Open();
end;

procedure TfrmRevisionChangeOrderStatusDEF.tvStatusCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmRevisionChangeOrderStatusDEF.tvStatusEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvStatusDescription) or
      (AItem = tvStatusCOR) then AAllow := True;
end;

end.
