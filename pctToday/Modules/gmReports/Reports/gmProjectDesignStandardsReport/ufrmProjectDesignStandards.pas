unit ufrmProjectDesignStandards;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Data.DB, Data.Win.ADODB, cxTextEdit, cxDBEdit, cxLabel,
  cxImageComboBox, cxCurrencyEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProjectDesignStandards = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    dsProjectInfo: TDataSource;
    dsStandards: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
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
    JvCaptionPanel3: TJvCaptionPanel;
    cxDBComboBox1: TcxDBComboBox;
    cxDBComboBox2: TcxDBComboBox;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxDBComboBox3: TcxDBComboBox;
    cxDBCurrencyEdit6: TcxDBCurrencyEdit;
    cxDBCurrencyEdit7: TcxDBCurrencyEdit;
    cxDBImageComboBox1: TcxDBImageComboBox;
    cxDBComboBox4: TcxDBComboBox;
    cxDBComboBox5: TcxDBComboBox;
    cxDBCurrencyEdit8: TcxDBCurrencyEdit;
    cxDBComboBox6: TcxDBComboBox;
    Label16: TLabel;
    cxDBImageComboBox2: TcxDBImageComboBox;
    Label17: TLabel;
    cxDBCurrencyEdit9: TcxDBCurrencyEdit;
    JvCaptionPanel4: TJvCaptionPanel;
    Label18: TLabel;
    Label19: TLabel;
    cxDBImageComboBox3: TcxDBImageComboBox;
    cxDBCurrencyEdit10: TcxDBCurrencyEdit;
    JvCaptionPanel5: TJvCaptionPanel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    JvCaptionPanel6: TJvCaptionPanel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    JvCaptionPanel7: TJvCaptionPanel;
    Label27: TLabel;
    Label28: TLabel;
    cxDBComboBox7: TcxDBComboBox;
    cxDBImageComboBox5: TcxDBImageComboBox;
    cxDBImageComboBox6: TcxDBImageComboBox;
    cxDBCurrencyEdit11: TcxDBCurrencyEdit;
    cxDBImageComboBox4: TcxDBImageComboBox;
    cxDBImageComboBox7: TcxDBImageComboBox;
    cxDBComboBox9: TcxDBComboBox;
    cxDBImageComboBox8: TcxDBImageComboBox;
    cxDBComboBox10: TcxDBComboBox;
    qryProjectInfo: TFDQuery;
    datStandards: TFDQuery;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datStandardsNewRecord(DataSet: TDataSet);
  private
    FProjectID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmProjectDesignStandards: TfrmProjectDesignStandards;

implementation

{$R *.dfm}

uses udmProjectDesignStandardsReport;

procedure TfrmProjectDesignStandards.acCancelExecute(Sender: TObject);
begin
  datStandards.Cancel;
end;

procedure TfrmProjectDesignStandards.acSaveExecute(Sender: TObject);
begin
  if datStandards.State in dsEditModes then datStandards.Post;
end;

procedure TfrmProjectDesignStandards.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datStandards.Active and (datStandards.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectDesignStandards.datStandardsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
end;

procedure TfrmProjectDesignStandards.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datStandards.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datStandards.Post
    else
      datStandards.Cancel;
  end;
end;

procedure TfrmProjectDesignStandards.FormShow(Sender: TObject);
begin
  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open;

  datStandards.Close;
  datStandards.ParamByName('ProjectID').AsInteger := FProjectID;
  datStandards.Open;
end;

end.
