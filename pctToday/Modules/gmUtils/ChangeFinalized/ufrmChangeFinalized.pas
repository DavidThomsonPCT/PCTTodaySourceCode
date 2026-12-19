unit ufrmChangeFinalized;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxTextEdit, cxDBEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCurrencyEdit,
  System.Actions, Vcl.ActnList, cxMaskEdit, cxDropDownEdit, cxCalendar,
  dxBarBuiltInMenu, cxPC, System.StrUtils;

type
  TfrmChangeFinalized = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    edtJobSearch: TEdit;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    Label2: TLabel;
    Label3: TLabel;
    qryJobInfo: TFDQuery;
    dsJobinfo: TDataSource;
    ActionList1: TActionList;
    datAppliance: TFDQuery;
    dsAppliance: TDataSource;
    datTile: TFDQuery;
    dsTile: TDataSource;
    acSaveApp: TAction;
    acCancelApp: TAction;
    acSaveTL: TAction;
    acCancelTL: TAction;
    datCounterTop: TFDQuery;
    dsCounterTop: TDataSource;
    acSaveSS: TAction;
    acCancelSS: TAction;
    datWood: TFDQuery;
    dsWood: TDataSource;
    acSaveWD: TAction;
    acCancelWD: TAction;
    datCarpet: TFDQuery;
    dsCarpet: TDataSource;
    datWindow: TFDQuery;
    dsWindow: TDataSource;
    datDesign: TFDQuery;
    dsDesign: TDataSource;
    acSaveCP: TAction;
    acCancelCP: TAction;
    acSaveWC: TAction;
    acCancelWC: TAction;
    acSaveDS: TAction;
    acCancelDS: TAction;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxTabSheet3: TcxTabSheet;
    Panel1: TPanel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    JvCaptionPanel4: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxDBCurrencyEdit6: TcxDBCurrencyEdit;
    cxDBCurrencyEdit13: TcxDBCurrencyEdit;
    cxDBCurrencyEdit14: TcxDBCurrencyEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBCurrencyEdit15: TcxDBCurrencyEdit;
    Button5: TButton;
    Button6: TButton;
    cxDBCurrencyEdit33: TcxDBCurrencyEdit;
    cxDBCurrencyEdit46: TcxDBCurrencyEdit;
    cxDBCurrencyEdit55: TcxDBCurrencyEdit;
    cxDBDateEdit3: TcxDBDateEdit;
    JvCaptionPanel5: TJvCaptionPanel;
    cxDBCurrencyEdit16: TcxDBCurrencyEdit;
    cxDBCurrencyEdit17: TcxDBCurrencyEdit;
    cxDBCurrencyEdit18: TcxDBCurrencyEdit;
    cxDBCurrencyEdit19: TcxDBCurrencyEdit;
    cxDBCurrencyEdit20: TcxDBCurrencyEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBCurrencyEdit21: TcxDBCurrencyEdit;
    Button7: TButton;
    Button8: TButton;
    cxDBCurrencyEdit40: TcxDBCurrencyEdit;
    cxDBCurrencyEdit47: TcxDBCurrencyEdit;
    cxDBCurrencyEdit56: TcxDBCurrencyEdit;
    cxDBDateEdit4: TcxDBDateEdit;
    JvCaptionPanel6: TJvCaptionPanel;
    cxDBCurrencyEdit22: TcxDBCurrencyEdit;
    cxDBCurrencyEdit23: TcxDBCurrencyEdit;
    cxDBCurrencyEdit24: TcxDBCurrencyEdit;
    cxDBCurrencyEdit25: TcxDBCurrencyEdit;
    cxDBCurrencyEdit26: TcxDBCurrencyEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBCurrencyEdit27: TcxDBCurrencyEdit;
    Button9: TButton;
    Button10: TButton;
    cxDBCurrencyEdit41: TcxDBCurrencyEdit;
    cxDBCurrencyEdit48: TcxDBCurrencyEdit;
    cxDBCurrencyEdit57: TcxDBCurrencyEdit;
    cxDBDateEdit5: TcxDBDateEdit;
    JvCaptionPanel7: TJvCaptionPanel;
    cxDBCurrencyEdit28: TcxDBCurrencyEdit;
    cxDBCurrencyEdit29: TcxDBCurrencyEdit;
    cxDBCurrencyEdit30: TcxDBCurrencyEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    Button11: TButton;
    Button12: TButton;
    cxDBCurrencyEdit42: TcxDBCurrencyEdit;
    cxDBCurrencyEdit49: TcxDBCurrencyEdit;
    cxDBCurrencyEdit52: TcxDBCurrencyEdit;
    cxDBCurrencyEdit58: TcxDBCurrencyEdit;
    cxDBDateEdit6: TcxDBDateEdit;
    JvCaptionPanel8: TJvCaptionPanel;
    cxDBCurrencyEdit34: TcxDBCurrencyEdit;
    cxDBCurrencyEdit35: TcxDBCurrencyEdit;
    cxDBCurrencyEdit36: TcxDBCurrencyEdit;
    cxDBCurrencyEdit37: TcxDBCurrencyEdit;
    cxDBCurrencyEdit38: TcxDBCurrencyEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBCurrencyEdit39: TcxDBCurrencyEdit;
    Button13: TButton;
    Button14: TButton;
    cxDBCurrencyEdit43: TcxDBCurrencyEdit;
    cxDBCurrencyEdit50: TcxDBCurrencyEdit;
    cxDBCurrencyEdit59: TcxDBCurrencyEdit;
    cxDBDateEdit7: TcxDBDateEdit;
    Panel2: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Panel3: TPanel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    JvCaptionPanel9: TJvCaptionPanel;
    cxDBCurrencyEdit60: TcxDBCurrencyEdit;
    cxDBCurrencyEdit61: TcxDBCurrencyEdit;
    cxDBCurrencyEdit62: TcxDBCurrencyEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    Button15: TButton;
    Button16: TButton;
    cxDBDateEdit8: TcxDBDateEdit;
    JvCaptionPanel10: TJvCaptionPanel;
    cxDBCurrencyEdit63: TcxDBCurrencyEdit;
    cxDBCurrencyEdit64: TcxDBCurrencyEdit;
    cxDBCurrencyEdit65: TcxDBCurrencyEdit;
    cxDBCurrencyEdit66: TcxDBCurrencyEdit;
    cxDBCurrencyEdit67: TcxDBCurrencyEdit;
    cxDBTextEdit11: TcxDBTextEdit;
    cxDBCurrencyEdit68: TcxDBCurrencyEdit;
    Button17: TButton;
    Button18: TButton;
    cxDBDateEdit9: TcxDBDateEdit;
    JvCaptionPanel11: TJvCaptionPanel;
    cxDBCurrencyEdit69: TcxDBCurrencyEdit;
    cxDBCurrencyEdit70: TcxDBCurrencyEdit;
    cxDBCurrencyEdit71: TcxDBCurrencyEdit;
    cxDBCurrencyEdit72: TcxDBCurrencyEdit;
    cxDBCurrencyEdit73: TcxDBCurrencyEdit;
    cxDBTextEdit12: TcxDBTextEdit;
    cxDBCurrencyEdit74: TcxDBCurrencyEdit;
    Button19: TButton;
    Button20: TButton;
    cxDBDateEdit10: TcxDBDateEdit;
    JvCaptionPanel12: TJvCaptionPanel;
    cxDBCurrencyEdit75: TcxDBCurrencyEdit;
    cxDBCurrencyEdit76: TcxDBCurrencyEdit;
    cxDBCurrencyEdit77: TcxDBCurrencyEdit;
    cxDBCurrencyEdit78: TcxDBCurrencyEdit;
    cxDBCurrencyEdit79: TcxDBCurrencyEdit;
    cxDBTextEdit13: TcxDBTextEdit;
    cxDBCurrencyEdit80: TcxDBCurrencyEdit;
    Button21: TButton;
    Button22: TButton;
    cxDBDateEdit11: TcxDBDateEdit;
    JvCaptionPanel13: TJvCaptionPanel;
    cxDBCurrencyEdit81: TcxDBCurrencyEdit;
    cxDBCurrencyEdit82: TcxDBCurrencyEdit;
    cxDBCurrencyEdit83: TcxDBCurrencyEdit;
    cxDBCurrencyEdit84: TcxDBCurrencyEdit;
    cxDBCurrencyEdit85: TcxDBCurrencyEdit;
    cxDBTextEdit14: TcxDBTextEdit;
    cxDBCurrencyEdit86: TcxDBCurrencyEdit;
    Button23: TButton;
    Button24: TButton;
    cxDBDateEdit12: TcxDBDateEdit;
    JvCaptionPanel14: TJvCaptionPanel;
    cxDBCurrencyEdit87: TcxDBCurrencyEdit;
    cxDBCurrencyEdit88: TcxDBCurrencyEdit;
    cxDBCurrencyEdit89: TcxDBCurrencyEdit;
    cxDBTextEdit15: TcxDBTextEdit;
    Button25: TButton;
    Button26: TButton;
    cxDBDateEdit13: TcxDBDateEdit;
    JvCaptionPanel15: TJvCaptionPanel;
    cxDBCurrencyEdit90: TcxDBCurrencyEdit;
    cxDBCurrencyEdit91: TcxDBCurrencyEdit;
    cxDBCurrencyEdit92: TcxDBCurrencyEdit;
    cxDBCurrencyEdit93: TcxDBCurrencyEdit;
    cxDBCurrencyEdit94: TcxDBCurrencyEdit;
    cxDBTextEdit16: TcxDBTextEdit;
    cxDBCurrencyEdit95: TcxDBCurrencyEdit;
    Button27: TButton;
    Button28: TButton;
    cxDBDateEdit14: TcxDBDateEdit;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBCurrencyEdit31: TcxDBCurrencyEdit;
    cxDBCurrencyEdit44: TcxDBCurrencyEdit;
    cxDBCurrencyEdit51: TcxDBCurrencyEdit;
    cxDBCurrencyEdit53: TcxDBCurrencyEdit;
    Button1: TButton;
    Button2: TButton;
    cxDBCurrencyEdit7: TcxDBCurrencyEdit;
    cxDBCurrencyEdit9: TcxDBCurrencyEdit;
    cxDBCurrencyEdit8: TcxDBCurrencyEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBCurrencyEdit10: TcxDBCurrencyEdit;
    cxDBCurrencyEdit11: TcxDBCurrencyEdit;
    cxDBCurrencyEdit12: TcxDBCurrencyEdit;
    cxDBCurrencyEdit32: TcxDBCurrencyEdit;
    cxDBCurrencyEdit45: TcxDBCurrencyEdit;
    cxDBCurrencyEdit54: TcxDBCurrencyEdit;
    Button3: TButton;
    Button4: TButton;
    cxDBCurrencyEdit96: TcxDBCurrencyEdit;
    Label36: TLabel;
    cxDBCurrencyEdit97: TcxDBCurrencyEdit;
    cxDBCurrencyEdit98: TcxDBCurrencyEdit;
    cxDBCurrencyEdit99: TcxDBCurrencyEdit;
    cxDBCurrencyEdit100: TcxDBCurrencyEdit;
    cxDBCurrencyEdit101: TcxDBCurrencyEdit;
    cxDBCurrencyEdit102: TcxDBCurrencyEdit;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveAppExecute(Sender: TObject);
    procedure acCancelAppExecute(Sender: TObject);
    procedure acSaveTLExecute(Sender: TObject);
    procedure acCancelTLExecute(Sender: TObject);
    procedure acSaveSSExecute(Sender: TObject);
    procedure acCancelSSExecute(Sender: TObject);
    procedure acSaveWDExecute(Sender: TObject);
    procedure acCancelWDExecute(Sender: TObject);
    procedure acSaveCPExecute(Sender: TObject);
    procedure acCancelCPExecute(Sender: TObject);
    procedure acSaveWCExecute(Sender: TObject);
    procedure acCancelWCExecute(Sender: TObject);
    procedure acSaveDSExecute(Sender: TObject);
    procedure acCancelDSExecute(Sender: TObject);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure datApplianceAfterPost(DataSet: TDataSet);
    procedure datApplianceBeforePost(DataSet: TDataSet);
  private
    FRequestedBy, FReason: String;
    procedure GetData(const aJobID: integer);
    procedure JobSearch(const aSearch: String);
    procedure CloseDatasets;
    procedure ChangeLog;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmChangeFinalized: TfrmChangeFinalized;

implementation

{$R *.dfm}

uses udmChangeFinalized, ufrmFindJob, ufrmChangeReason;

procedure TfrmChangeFinalized.acCancelAppExecute(Sender: TObject);
begin
  datAppliance.Cancel;
end;

procedure TfrmChangeFinalized.acCancelCPExecute(Sender: TObject);
begin
  datCarpet.Cancel;
end;

procedure TfrmChangeFinalized.acCancelDSExecute(Sender: TObject);
begin
  datDesign.Cancel;
end;

procedure TfrmChangeFinalized.acCancelSSExecute(Sender: TObject);
begin
  datCounterTop.Cancel;
end;

procedure TfrmChangeFinalized.acCancelTLExecute(Sender: TObject);
begin
  datTile.Cancel;
end;

procedure TfrmChangeFinalized.acCancelWCExecute(Sender: TObject);
begin
  datWindow.Cancel;
end;

procedure TfrmChangeFinalized.acCancelWDExecute(Sender: TObject);
begin
  datWood.Cancel;
end;

procedure TfrmChangeFinalized.acSaveAppExecute(Sender: TObject);
begin
  if datAppliance.State in [dsEdit] then datAppliance.Post;
  CloseDatasets;
end;

procedure TfrmChangeFinalized.acSaveCPExecute(Sender: TObject);
begin
  if datCarpet.State in [dsEdit] then datCarpet.Post;
  CloseDatasets;
end;

procedure TfrmChangeFinalized.acSaveDSExecute(Sender: TObject);
begin
  if datDesign.State in [dsEdit] then datDesign.Post;
  CloseDatasets;
end;

procedure TfrmChangeFinalized.acSaveSSExecute(Sender: TObject);
begin
  if datCounterTop.State in [dsEdit] then datCounterTop.Post;
  CloseDatasets;
end;

procedure TfrmChangeFinalized.acSaveTLExecute(Sender: TObject);
begin
  if datTile.State in [dsEdit] then datTile.Post;
  CloseDatasets;
end;

procedure TfrmChangeFinalized.acSaveWCExecute(Sender: TObject);
begin
  if datWindow.State in [dsEdit] then datWindow.Post;
  CloseDatasets;
end;

procedure TfrmChangeFinalized.acSaveWDExecute(Sender: TObject);
begin
  if datWood.State in [dsEdit] then datWood.Post;
  CloseDatasets;
end;

procedure TfrmChangeFinalized.ActionList1Update(Action: TBasicAction; var Handled: Boolean);
begin
  acSaveApp.Enabled := datAppliance.Active and (datAppliance.State in [dsEdit]);
  acCancelApp.Enabled := acSaveApp.Enabled;

  acSaveSS.Enabled := datCounterTop.Active and (datCounterTop.State in [dsEdit]);
  acCancelSS.Enabled := acSaveSS.Enabled;

  acSaveTL.Enabled := datTile.Active and (datTile.State in [dsEdit]);
  acCancelTL.Enabled := acSaveTL.Enabled;

  acSaveWD.Enabled := datWood.Active and (datWood.State in [dsEdit]);
  acCancelWD.Enabled := acSaveWD.Enabled;

  acSaveCP.Enabled := datCarpet.Active and (datCarpet.State in [dsEdit]);
  acCancelCP.Enabled := acSaveCP.Enabled;

  acSaveWC.Enabled := datWindow.Active and (datWindow.State in [dsEdit]);
  acCancelWC.Enabled := acSaveWC.Enabled;

  acSaveDS.Enabled := datDesign.Active and (datDesign.State in [dsEdit]);
  acCancelDS.Enabled := acSaveDS.Enabled;

end;

procedure TfrmChangeFinalized.ChangeLog;
begin
  frmChangeReason.ShowModal;

  FRequestedBy := frmChangeReason.RequestedBy;
  FReason := frmChangeReason.Reason;

//  datChangeLog.Insert;
//  datChangeLog.FieldByName('RequestedBy').AsString := FRequestedBy;
//  datChangeLog.FieldByName('Reason').AsString := FReason;
//  datChangeLog.Post;
end;

procedure TfrmChangeFinalized.CloseDatasets;
var
  i : integer;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if TFDQuery(components[i]).Active = True then
        TFDQuery(components[i]).Active := False;
    end;
  end;
end;

procedure TfrmChangeFinalized.datApplianceAfterPost(DataSet: TDataSet);
begin
  ChangeLog;
end;

procedure TfrmChangeFinalized.datApplianceBeforePost(DataSet: TDataSet);
begin
  if ContainsText(DataSet.FieldByName('Finalized_Date').AsString,'1899') then DataSet.FieldByName('Finalized_Date').Clear;
  if ContainsText(DataSet.FieldByName('Sold_Date').AsString,'1899') then DataSet.FieldByName('Sold_Date').Clear;
end;

procedure TfrmChangeFinalized.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('LOggedDate').AsDateTime := Now;
end;

procedure TfrmChangeFinalized.edtJobSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
  end;
end;

procedure TfrmChangeFinalized.GetData(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := aJobID;
  qryJobInfo.Open();

  datAppliance.Close;
  datAppliance.ParamByName('JobID').AsInteger := aJobID;
  datAppliance.Open();
  cxDBCurrencyEdit2.Enabled := datAppliance.RecordCount = 1;
  cxDBTextEdit3.Enabled := datAppliance.RecordCount = 1;
  cxDBCurrencyEdit31.Enabled := datAppliance.RecordCount = 1;
  cxDBCurrencyEdit44.Enabled := datAppliance.RecordCount = 1;
  cxDBCurrencyEdit51.Enabled := datAppliance.RecordCount = 1;
  cxDBCurrencyEdit53.Enabled := datAppliance.RecordCount = 1;
  cxDBCurrencyEdit102.Enabled := datAppliance.RecordCount = 1;
  cxDBDateEdit1.Enabled := datAppliance.RecordCount = 1;

  datCounterTop.Close;
  datCounterTop.ParamByName('JobID').AsInteger := aJobID;
  datCounterTop.Open();
  cxDBCurrencyEdit8.Enabled := datCounterTop.RecordCount = 1;
  cxDBTextEdit4.Enabled := datCounterTop.RecordCount = 1;
  cxDBCurrencyEdit10.Enabled := datCounterTop.RecordCount = 1;
  cxDBCurrencyEdit11.Enabled := datCounterTop.RecordCount = 1;
  cxDBCurrencyEdit12.Enabled := datCounterTop.RecordCount = 1;
  cxDBCurrencyEdit32.Enabled := datCounterTop.RecordCount = 1;
  cxDBCurrencyEdit45.Enabled := datCounterTop.RecordCount = 1;
  cxDBCurrencyEdit54.Enabled := datCounterTop.RecordCount = 1;
  cxDBCurrencyEdit101.Enabled := datCounterTop.RecordCount = 1;
  cxDBDateEdit2.Enabled := datCounterTop.RecordCount = 1;

  datTile.Close;
  datTile.ParamByName('JobID').AsInteger := aJobID;
  datTile.Open();
  cxDBCurrencyEdit5.Enabled := datTile.RecordCount = 1;
  cxDBTextEdit5.Enabled := datTile.RecordCount = 1;
  cxDBCurrencyEdit13.Enabled := datTile.RecordCount = 1;
  cxDBCurrencyEdit14.Enabled := datTile.RecordCount = 1;
  cxDBCurrencyEdit15.Enabled := datTile.RecordCount = 1;
  cxDBCurrencyEdit33.Enabled := datTile.RecordCount = 1;
  cxDBCurrencyEdit46.Enabled := datTile.RecordCount = 1;
  cxDBCurrencyEdit55.Enabled := datTile.RecordCount = 1;
  cxDBCurrencyEdit100.Enabled := datTile.RecordCount = 1;
  cxDBDateEdit3.Enabled := datTile.RecordCount = 1;

  datWood.Close;
  datWood.ParamByName('JobID').AsInteger := aJobID;
  datWood.Open();
  cxDBCurrencyEdit17.Enabled := datWood.RecordCount = 1;
  cxDBTextEdit6.Enabled := datWood.RecordCount = 1;
  cxDBCurrencyEdit19.Enabled := datWood.RecordCount = 1;
  cxDBCurrencyEdit20.Enabled := datWood.RecordCount = 1;
  cxDBCurrencyEdit21.Enabled := datWood.RecordCount = 1;
  cxDBCurrencyEdit40.Enabled := datWood.RecordCount = 1;
  cxDBCurrencyEdit47.Enabled := datWood.RecordCount = 1;
  cxDBCurrencyEdit56.Enabled := datWood.RecordCount = 1;
  cxDBCurrencyEdit99.Enabled := datWood.RecordCount = 1;
  cxDBDateEdit4.Enabled := datWood.RecordCount = 1;

  datCarpet.Close;
  datCarpet.ParamByName('JobID').AsInteger := aJobID;
  datCarpet.Open();
  cxDBCurrencyEdit23.Enabled := datCarpet.RecordCount = 1;
  cxDBTextEdit7.Enabled := datCarpet.RecordCount = 1;
  cxDBCurrencyEdit25.Enabled := datCarpet.RecordCount = 1;
  cxDBCurrencyEdit26.Enabled := datCarpet.RecordCount = 1;
  cxDBCurrencyEdit27.Enabled := datCarpet.RecordCount = 1;
  cxDBCurrencyEdit41.Enabled := datCarpet.RecordCount = 1;
  cxDBCurrencyEdit48.Enabled := datCarpet.RecordCount = 1;
  cxDBCurrencyEdit57.Enabled := datCarpet.RecordCount = 1;
  cxDBCurrencyEdit98.Enabled := datCarpet.RecordCount = 1;
  cxDBDateEdit5.Enabled := datCarpet.RecordCount = 1;

  datWindow.Close;
  datWindow.ParamByName('JobID').AsInteger := aJobID;
  datWindow.Open();
  cxDBCurrencyEdit29.Enabled := datWindow.RecordCount = 1;
  cxDBTextEdit8.Enabled := datWindow.RecordCount = 1;
  cxDBCurrencyEdit42.Enabled := datWindow.RecordCount = 1;
  cxDBCurrencyEdit49.Enabled := datWindow.RecordCount = 1;
  cxDBCurrencyEdit52.Enabled := datWindow.RecordCount = 1;
  cxDBCurrencyEdit58.Enabled := datWindow.RecordCount = 1;
  cxDBCurrencyEdit96.Enabled := datWindow.RecordCount = 1;
  cxDBDateEdit6.Enabled := datWindow.RecordCount = 1;

  datDesign.Close;
  datDesign.ParamByName('JobID').AsInteger := aJobID;
  datDesign.Open();
  cxDBCurrencyEdit35.Enabled := datDesign.RecordCount = 1;
  cxDBTextEdit9.Enabled := datDesign.RecordCount = 1;
  cxDBCurrencyEdit37.Enabled := datDesign.RecordCount = 1;
  cxDBCurrencyEdit38.Enabled := datDesign.RecordCount = 1;
  cxDBCurrencyEdit39.Enabled := datDesign.RecordCount = 1;
  cxDBCurrencyEdit43.Enabled := datDesign.RecordCount = 1;
  cxDBCurrencyEdit50.Enabled := datDesign.RecordCount = 1;
  cxDBCurrencyEdit59.Enabled := datDesign.RecordCount = 1;
  cxDBCurrencyEdit97.Enabled := datDesign.RecordCount = 1;
  cxDBDateEdit7.Enabled := datDesign.RecordCount = 1;
end;

procedure TfrmChangeFinalized.JobSearch(const aSearch: String);
var
  FJobID: Integer;
begin
  Screen.Cursor := crSQLWait;
  if FindJob(edtJobSearch.Text, FJobID) then
  begin
      GetData(FJobID);
  end;
end;

procedure TfrmChangeFinalized.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
  edtJobSearch.Text := DataSet.FieldByName('JobNum').AsString;
end;

end.
