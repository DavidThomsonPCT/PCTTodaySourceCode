unit ufrmMobileCarriers;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.ImageList, Vcl.ImgList,
  cxImageList, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, cxTextEdit, System.UITypes;

type
  TfrmMobileCarriers = class(TForm)
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    pnlCarriers: TJvCaptionPanel;
    tvCarriers: TcxGridDBTableView;
    lvCarriers: TcxGridLevel;
    grdCarriers: TcxGrid;
    datCarriers: TFDQuery;
    dsCarriers: TDataSource;
    tvCarriersMobileCarrier: TcxGridDBColumn;
    tvCarriersSMSGatewayDomain: TcxGridDBColumn;
    tvCarriersMMSGatewayDomain: TcxGridDBColumn;
    tvCarriersGateway: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datCarriersBeforeInsert(DataSet: TDataSet);
  private
    { Private declarations }
    function CarrierAlreadyExists(const aCarrier: String): boolean;
  public
    { Public declarations }
  end;

var
  frmMobileCarriers: TfrmMobileCarriers;

implementation

{$R *.dfm}

uses ufrmAlerts;

procedure TfrmMobileCarriers.acCancelExecute(Sender: TObject);
begin
  datCarriers.Cancel;
end;

procedure TfrmMobileCarriers.acNewExecute(Sender: TObject);
begin
  if datCarriers.State in [dsEdit, dsInsert] then datCarriers.Post;
  datCarriers.Insert;
end;

procedure TfrmMobileCarriers.acSaveExecute(Sender: TObject);
begin
  if datCarriers.State in [dsEdit, dsInsert] then datCarriers.Post;
end;

procedure TfrmMobileCarriers.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCarriers.Active and (datCarriers.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmMobileCarriers.CarrierAlreadyExists(
  const aCarrier: String): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Carrier').AsString := aCarrier;
  qryAlreadyExists.Open();
  if (qryAlreadyExists.RecordCount = 1) and (qryAlreadyExists.FieldByName('CarrierCount').AsInteger > 0) then
    Result := True;
  qryAlreadyExists.Close;
end;

procedure TfrmMobileCarriers.datCarriersBeforeInsert(DataSet: TDataSet);
begin
  if CarrierAlreadyExists(DataSet.FieldByName('MobileCarrier').AsString) then
  begin
    MessageDlg('Carrier already Exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmMobileCarriers.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCarriers.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datCarriers.Post;
    end;
  end;
end;

procedure TfrmMobileCarriers.FormShow(Sender: TObject);
begin
  datCarriers.Close;
  datCarriers.Open;
end;

end.
