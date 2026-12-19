unit ufrmProductLineBids;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxTextEdit, Vcl.StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.UITypes, dxUIAClasses;

type
  TfrmProductLineBids = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    datAppliance: TADODataSet;
    datCounterTop: TADODataSet;
    datTile: TADODataSet;
    datWood: TADODataSet;
    datCarpet: TADODataSet;
    datWindow: TADODataSet;
    dsAppliance: TDataSource;
    dsCounterTop: TDataSource;
    dsTile: TDataSource;
    dsWood: TDataSource;
    dsCarpet: TDataSource;
    dsWindow: TDataSource;

    pnlApp: TJvCaptionPanel;
    lbAppRequestBy: TLabel;
    lbAppRequestDate: TLabel;
    lbAppCompleteBy: TLabel;
    lbAppCompleteDate: TLabel;
    lbAppBidSendBy: TLabel;
    lbAppBidSendDate: TLabel;
    edtAppRequestedBy: TcxDBTextEdit;
    edtAppCompleteBy: TcxDBTextEdit;
    edtAppBidSentBy: TcxDBTextEdit;
    edtAppRequestedDate: TcxDBDateEdit;
    edtAppCompleteDate: TcxDBDateEdit;
    edtAppBidSentDate: TcxDBDateEdit;

    pnlSS: TJvCaptionPanel;
    lbSSRequestBy: TLabel;
    lbSSRequestDate: TLabel;
    lbSSCompleteBy: TLabel;
    lbSSCompleteDate: TLabel;
    lbSSBidSendBy: TLabel;
    lbSSBidSendDate: TLabel;
    edtSSRequestedBy: TcxDBTextEdit;
    edtSSCompleteBy: TcxDBTextEdit;
    edtSSBidSentBy: TcxDBTextEdit;
    edtSSRequestedDate: TcxDBDateEdit;
    edtSSCompleteDate: TcxDBDateEdit;
    edtSSBidSentDate: TcxDBDateEdit;

    pnlTL: TJvCaptionPanel;
    lbTLRequestBy: TLabel;
    lbTLRequestDate: TLabel;
    lbTLCompleteBy: TLabel;
    lbTLCompleteDate: TLabel;
    lbTLBidSendBy: TLabel;
    lbTLBidSendDate: TLabel;
    edtTLRequestedBy: TcxDBTextEdit;
    edtTLCompleteBy: TcxDBTextEdit;
    edtTLBidSentBy: TcxDBTextEdit;
    edtTLRequestedDate: TcxDBDateEdit;
    edtTLCompleteDate: TcxDBDateEdit;
    edtTLBidSentDate: TcxDBDateEdit;

    pnlWD: TJvCaptionPanel;
    lbWDRequestBy: TLabel;
    lbWDRequestDate: TLabel;
    lbWDCompleteBy: TLabel;
    lbWDCompleteDate: TLabel;
    lbWDBidSendBy: TLabel;
    lbWDBidSendDate: TLabel;
    edtWDRequestedBy: TcxDBTextEdit;
    edtWDCompleteBy: TcxDBTextEdit;
    edtWDBidSentBy: TcxDBTextEdit;
    edtWDRequestedDate: TcxDBDateEdit;
    edtWDCompleteDate: TcxDBDateEdit;
    edtWDBidSentDate: TcxDBDateEdit;

    pnlCP: TJvCaptionPanel;
    lbCPRequestBy: TLabel;
    lbCPRequestDate: TLabel;
    lbCPCompleteBy: TLabel;
    lbCPCompleteDate: TLabel;
    lbCPBidSendBy: TLabel;
    lbCPBidSendDate: TLabel;
    edtCPRequestedBy: TcxDBTextEdit;
    edtCPCompleteBy: TcxDBTextEdit;
    edtCPBidSentBy: TcxDBTextEdit;
    edtCPRequestedDate: TcxDBDateEdit;
    edtCPCompleteDate: TcxDBDateEdit;
    edtCPBidSentDate: TcxDBDateEdit;

    pnlWC: TJvCaptionPanel;
    lbWCRequestBy: TLabel;
    lbWCRequestDate: TLabel;
    lbWCCompleteBy: TLabel;
    lbWCCompleteDate: TLabel;
    lbWCBidSendBy: TLabel;
    lbWCBidSendDate: TLabel;
    edtWCRequestedBy: TcxDBTextEdit;
    edtWCCompleteBy: TcxDBTextEdit;
    edtWCBidSentBy: TcxDBTextEdit;
    edtWCRequestedDate: TcxDBDateEdit;
    edtWCCompleteDate: TcxDBDateEdit;
    edtWCBidSentDate: TcxDBDateEdit;
    qryJobInfo: TADODataSet;
    qrySSCurrentPriceSchedule: TADODataSet;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtAppRequestedDatePropertiesCloseUp(Sender: TObject);
    procedure edtAppCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtAppBidSentDatePropertiesCloseUp(Sender: TObject);
    procedure datApplianceNewRecord(DataSet: TDataSet);
    procedure edtAppRequestedDatePropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure datApplianceAfterOpen(DataSet: TDataSet);
    procedure datCounterTopAfterOpen(DataSet: TDataSet);
    procedure datTileAfterOpen(DataSet: TDataSet);
    procedure datWoodAfterOpen(DataSet: TDataSet);
    procedure datCarpetAfterOpen(DataSet: TDataSet);
    procedure datWindowAfterOpen(DataSet: TDataSet);
    procedure datApplianceBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetAppliance(const aJobID: integer);
    procedure GetCounterTop(const aJobID: integer);
    procedure GetTile(const aJobID: integer);
    procedure GetWood(const aJobID: integer);
    procedure GetCarpet(const aJobID: integer);
    procedure GetWindow(const aJobID: integer);
    function CurrentSSPriceScheduleID() : integer;
    function DateBackDated(const aDate: TDateTime): Boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProductLineBids: TfrmProductLineBids;

implementation

{$R *.dfm}

uses udmProductLines, ugasBinder;

{ TfrmProductLineBids }

procedure TfrmProductLineBids.acCancelExecute(Sender: TObject);
begin
  datAppliance.Cancel;
  datCounterTop.Cancel;
  datTile.Cancel;
  datWood.Cancel;
  datCarpet.Cancel;
  datWindow.Cancel;
end;

procedure TfrmProductLineBids.acSaveExecute(Sender: TObject);
begin
  if datAppliance.State in [dsEdit, dsInsert] then datAppliance.Post;
  if datCounterTop.State in [dsEdit, dsInsert] then datCounterTop.Post;
  if datTile.State in [dsEdit, dsInsert] then datTile.Post;
  if datWood.State in [dsEdit, dsInsert] then datWood.Post;
  if datCarpet.State in [dsEdit, dsInsert] then datCarpet.Post;
  if datWindow.State in [dsEdit, dsInsert] then datWindow.Post;
end;

procedure TfrmProductLineBids.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datAppliance.Active and (datAppliance.State in [dsEdit, dsInsert])) or
    (datCounterTop.Active and (datCounterTop.State in [dsEdit, dsInsert])) or
    (datTile.Active and (datTile.State in [dsEdit, dsInsert])) or
    (datWood.Active and (datWood.State in [dsEdit, dsInsert])) or
    (datCarpet.Active and (datCarpet.State in [dsEdit, dsInsert])) or
    (datWindow.Active and (datWindow.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmProductLineBids.CurrentSSPriceScheduleID: integer;
begin
  Result := 0;
  qrySSCurrentPriceSchedule.Close;
  qrySSCurrentPriceSchedule.Open;
  if qrySSCurrentPriceSchedule.RecordCount = 1 then
    Result := qrySSCurrentPriceSchedule.FieldByName('ID').AsInteger;
  qrySSCurrentPriceSchedule.Close;
end;

procedure TfrmProductLineBids.datApplianceAfterOpen(DataSet: TDataSet);
begin
 edtAppBidSentDate.Enabled := not(DataSet.FieldByName('Complete_Date').IsNull);
end;

procedure TfrmProductLineBids.datApplianceBeforePost(DataSet: TDataSet);
begin
//  if DataSet.FieldByName('Requested_Date').IsNull then
//  begin
//    MessageDlg('Please enter a Requested Date.', mtError, [mbOK], 0);
//    Abort;
//  end;
end;

procedure TfrmProductLineBids.datApplianceNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('AccountManagerID').AsInteger := qryJobInfo.FieldByName('AccountManagerID').AsInteger;
  DataSet.FieldByName('PriceScheduleID').AsInteger := CurrentSSPriceScheduleID();
end;

procedure TfrmProductLineBids.datCarpetAfterOpen(DataSet: TDataSet);
begin
 edtCPBidSentDate.Enabled := not(DataSet.FieldByName('Complete_Date').IsNull);
end;

procedure TfrmProductLineBids.datCounterTopAfterOpen(DataSet: TDataSet);
begin
 edtSSBidSentDate.Enabled := not(DataSet.FieldByName('Complete_Date').IsNull);
end;

function TfrmProductLineBids.DateBackDated(const aDate: TDateTime): Boolean;
begin
  Result := aDate < Date;
end;

procedure TfrmProductLineBids.datTileAfterOpen(DataSet: TDataSet);
begin
 edtTLBidSentDate.Enabled := not(DataSet.FieldByName('Complete_Date').IsNull);
end;

procedure TfrmProductLineBids.datWindowAfterOpen(DataSet: TDataSet);
begin
 edtWCBidSentDate.Enabled := not(DataSet.FieldByName('Complete_Date').IsNull);
end;

procedure TfrmProductLineBids.datWoodAfterOpen(DataSet: TDataSet);
begin
 edtWDBidSentDate.Enabled := not(DataSet.FieldByName('Complete_Date').IsNull);
end;

procedure TfrmProductLineBids.edtAppBidSentDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('BidSent_By').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('BidSent_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLineBids.edtAppCompleteDatePropertiesCloseUp(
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

procedure TfrmProductLineBids.edtAppRequestedDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('Requested_By').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('Requested_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLineBids.edtAppRequestedDatePropertiesValidate(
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
        Error := True;
      end;
    end;
  end;
end;

procedure TfrmProductLineBids.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datAppliance.State in [dsEdit, dsInsert]) or
      (datCounterTop.State in [dsEdit, dsInsert]) or
       (datTile.State in [dsEdit, dsInsert]) or
        (datWood.State in [dsEdit, dsInsert]) or
         (datCarpet.State in [dsEdit, dsInsert]) or
          (datWindow.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) in [mrYes, mrNo, mrNone]) then
    begin
      datAppliance.Post;
      datCounterTop.Post;
      datTile.Post;
      datWood.Post;
      datCarpet.Post;
      datWindow.Post;
    end;
  end;
end;

procedure TfrmProductLineBids.FormShow(Sender: TObject);
begin
  pnlApp.CaptionColor := gasBinder.styAppliance.Color;
  pnlSS.CaptionColor := gasBinder.stySolidSurface.Color;
  pnlTL.CaptionColor := gasBinder.styTile.Color;
  pnlWD.CaptionColor := gasBinder.styWood.Color;
  pnlCP.CaptionColor := gasBinder.styCarpet.Color;
  pnlWC.CaptionColor := gasBinder.styWindow.Color;

  GetJobInfo(FJobID);
  GetAppliance(FJobID);
  GetCounterTop(FJobID);
  GetTile(FJobID);
  GetWood(FJobID);
  GetCarpet(FJobID);
  GetWindow(FJobID);
end;

procedure TfrmProductLineBids.GetAppliance(const aJobID: integer);
begin
  datAppliance.Close;
  datAppliance.Parameters.ParamByName('JobID').Value := aJobID;
  datAppliance.Open;
end;

procedure TfrmProductLineBids.GetCarpet(const aJobID: integer);
begin
  datCarpet.Close;
  datCarpet.Parameters.ParamByName('JobID').Value := aJobID;
  datCarpet.Open;
end;

procedure TfrmProductLineBids.GetCounterTop(const aJobID: integer);
begin
  datCounterTop.Close;
  datCounterTop.Parameters.ParamByName('JobID').Value := aJobID;
  datCounterTop.Open;
end;

procedure TfrmProductLineBids.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobinfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmProductLineBids.GetTile(const aJobID: integer);
begin
  datTile.Close;
  datTile.Parameters.ParamByName('JobID').Value := aJobID;
  datTile.Open;
end;

procedure TfrmProductLineBids.GetWindow(const aJobID: integer);
begin
  datWindow.Close;
  datWindow.Parameters.ParamByName('JobID').Value := aJobID;
  datWindow.Open;
end;

procedure TfrmProductLineBids.GetWood(const aJobID: integer);
begin
  datWood.Close;
  datWood.Parameters.ParamByName('JobID').Value := aJobID;
  datWood.Open;
end;

end.
