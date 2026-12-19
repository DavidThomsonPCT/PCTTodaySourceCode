unit ufrmMultiReceiving;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  System.ImageList, Vcl.ImgList, cxImageList, cxGraphics, System.Actions,
  Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, dxmdaset, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit,
  Vcl.StdCtrls, cxDropDownEdit, cxCalendar, cxTextEdit, cxMaskEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, System.UITypes;

type
  TfrmMultiReceiving = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    cxImageList: TcxImageList;
    ActionToolBar1: TActionToolBar;
    qryStatus: TFDQuery;
    dsStatus: TDataSource;
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    qryTypes: TFDQuery;
    dsTypes: TDataSource;
    datEntry: TdxMemData;
    datEntryStatusID: TIntegerField;
    datEntryLocationID: TIntegerField;
    datEntryComputerTypeID: TIntegerField;
    datEntryReceivedDate: TDateTimeField;
    datEntryMake: TStringField;
    datEntryModel: TStringField;
    dsEntry: TDataSource;
    datComputers: TFDQuery;
    dsComputers: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    edtStatusID: TcxDBLookupComboBox;
    edtLocationID: TcxDBLookupComboBox;
    edtComputerTypeID: TcxDBLookupComboBox;
    edtReceivedDate: TcxDBDateEdit;
    btnClear: TButton;
    btnCopy: TButton;
    edtMake: TcxDBTextEdit;
    edtModel: TcxDBTextEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    grdReceived: TcxGrid;
    tvReceived: TcxGridDBTableView;
    tvReceivedID: TcxGridDBColumn;
    tvReceivedStatusID: TcxGridDBColumn;
    tvReceivedLocationID: TcxGridDBColumn;
    tvReceivedComputerTypeID: TcxGridDBColumn;
    tvReceivedMake: TcxGridDBColumn;
    tvReceivedModel: TcxGridDBColumn;
    tvReceivedReceivedDate: TcxGridDBColumn;
    tvReceivedServiceTag: TcxGridDBColumn;
    tvReceivedCreatedBy: TcxGridDBColumn;
    tvReceivedCreatedDate: TcxGridDBColumn;
    lvReceived: TcxGridLevel;
    procedure btnCopyClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datComputersNewRecord(DataSet: TDataSet);
    procedure datEntryNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure OpenLookups;
    procedure OpenEntry;
    procedure SaveComputerData;
  public
    { Public declarations }
  end;

var
  frmMultiReceiving: TfrmMultiReceiving;

implementation

{$R *.dfm}

uses udmAssets;

procedure TfrmMultiReceiving.acCancelExecute(Sender: TObject);
begin
  if datComputers.ChangeCount > 0 then datComputers.CancelUpdates;
end;

procedure TfrmMultiReceiving.acSaveExecute(Sender: TObject);
begin
  SaveComputerData;
end;

procedure TfrmMultiReceiving.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datComputers.Active and (datComputers.ChangeCount > 0);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMultiReceiving.btnClearClick(Sender: TObject);
begin
  OpenEntry;
end;

procedure TfrmMultiReceiving.btnCopyClick(Sender: TObject);
begin
  if datEntry.State in [dsEdit, dsInsert] then datEntry.Post;

  if not(datComputers.Active) then datComputers.Open();
  datComputers.Insert;
  datComputers.FieldByName('StatusID').AsInteger := datEntry.FieldByName('StatusID').AsInteger;
  datComputers.FieldByName('LocationID').AsInteger := datEntry.FieldByName('LocationID').AsInteger;
  datComputers.FieldByName('ComputerTypeID').AsInteger := datEntry.FieldByName('ComputerTypeID').AsInteger;
  datComputers.FieldByName('Make').AsString := datEntry.FieldByName('Make').AsString;
  datComputers.FieldByName('Model').AsString := datEntry.FieldByName('Model').AsString;
  if not(datEntry.FieldByName('ReceivedDate').IsNull) then
    datComputers.FieldByName('ReceivedDate').AsDateTime := datEntry.FieldByName('ReceivedDate').AsDateTime;
  datComputers.Post;
end;

procedure TfrmMultiReceiving.datComputersNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmMultiReceiving.datEntryNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('StatusID').AsInteger := 3;
  DataSet.FieldByName('LocationID').AsInteger := 1;
end;

procedure TfrmMultiReceiving.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datComputers.ChangeCount > 0) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveComputerData
    else
      datComputers.CancelUpdates;
  end;
end;

procedure TfrmMultiReceiving.FormShow(Sender: TObject);
begin
  OpenLookups;
  OpenEntry;
end;

procedure TfrmMultiReceiving.OpenEntry;
begin
  datEntry.Close;
  datEntry.Open;
  datEntry.Insert;

  edtStatusID.SetFocus;
end;

procedure TfrmMultiReceiving.OpenLookups;
begin
  qryStatus.Close;
  qryStatus.Open();

  qryLocations.Close;
  qryLocations.Open();

  qryTypes.Close;
  qryTypes.Open();
end;

procedure TfrmMultiReceiving.SaveComputerData;
var
  iErrors: integer;
begin
  if datComputers.State in [dsEdit, dsInsert] then datComputers.Post;
  if datComputers.ChangeCount > 0 then
  begin
    dmAssets.conAssets.StartTransaction;
    iErrors := datComputers.ApplyUpdates;
    if iErrors = 0 then
    begin
      datComputers.CommitUpdates;
      dmAssets.conAssets.Commit;
    end
    else
    dmAssets.conAssets.Rollback;
  end;
end;

end.
