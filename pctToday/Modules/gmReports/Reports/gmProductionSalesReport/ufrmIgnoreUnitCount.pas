unit ufrmIgnoreUnitCount;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, System.Actions, Vcl.ActnList, cxTextEdit,
  cxDBEdit, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxLabel,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxMaskEdit, cxDropDownEdit,
  cxImageComboBox;

type
  TfrmIgnoreUnitCount = class(TForm)
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    qryJobInfo: TFDQuery;
    datProductionInfo: TFDQuery;
    dsJobInfo: TDataSource;
    dsProdcutionInfo: TDataSource;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    edtJob_Name: TcxDBTextEdit;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    cxLabel6: TcxLabel;
    cbIgnoreUnitCount: TcxDBImageComboBox;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datProductionInfoBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmIgnoreUnitCount: TfrmIgnoreUnitCount;

implementation

{$R *.dfm}

uses udmProductionSalesReport;

procedure TfrmIgnoreUnitCount.acCancelExecute(Sender: TObject);
begin
   datProductionInfo.Cancel;
end;

procedure TfrmIgnoreUnitCount.acSaveExecute(Sender: TObject);
begin
  if datProductionInfo.State in dsEditModes then  datProductionInfo.Post;
end;

procedure TfrmIgnoreUnitCount.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datProductionInfo.State in dsEditModes;
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmIgnoreUnitCount.datProductionInfoBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmIgnoreUnitCount.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProductionInfo.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProductionInfo.Post
    else
      datProductionInfo.Cancel;
    end;
end;

procedure TfrmIgnoreUnitCount.FormShow(Sender: TObject);
begin
  qryJobInfo.CLose;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  datProductionInfo.CLose;
  datProductionInfo.ParamByName('JobID').AsInteger := FJobID;
  datProductionInfo.Open();
end;

end.
