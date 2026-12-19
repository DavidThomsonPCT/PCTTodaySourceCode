unit ufrmIssueTypeAssignments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxTextEdit, cxDBLookupComboBox, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, PCTPageSetup,
  PCTPrintPreview, PCTPrint, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.UITypes, dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmIssueTypeAssignments = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    dsIssueTypes: TDataSource;
    dsIssueUsers: TDataSource;
    dsITUsers: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tvIssueTypes: TcxGridDBTableView;
    lvIssueTypes: TcxGridLevel;
    grdIssueTypes: TcxGrid;
    tvIssueUsers: TcxGridDBTableView;
    lvIssueUsers: TcxGridLevel;
    grdIssueUsers: TcxGrid;
    tvIssueTypesID: TcxGridDBColumn;
    tvIssueTypesIssueType: TcxGridDBColumn;
    tvIssueUsersUserID: TcxGridDBColumn;
    tvIssueUsersIssueTypeID: TcxGridDBColumn;
    qryIssueTypes: TFDQuery;
    qryITUsers: TFDQuery;
    datIssueUsers: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datIssueUsersNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmIssueTypeAssignments: TfrmIssueTypeAssignments;

implementation

{$R *.dfm}

uses udmHelpDesk;

procedure TfrmIssueTypeAssignments.acCancelExecute(Sender: TObject);
begin
  datIssueUsers.Cancel;
end;

procedure TfrmIssueTypeAssignments.acSaveExecute(Sender: TObject);
begin
  if datIssueUsers.State in [dsEdit, dsInsert] then datIssueUsers.Post;
end;

procedure TfrmIssueTypeAssignments.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datIssueUsers.Active and (datIssueUsers.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmIssueTypeAssignments.datIssueUsersNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('IssuetypeID').AsInteger := qryIssueTypes.FieldByName('ID').AsInteger;
end;

procedure TfrmIssueTypeAssignments.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datIssueUsers.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datIssueUsers.Post
    else
      datIssueUsers.Cancel;
  end;
end;

procedure TfrmIssueTypeAssignments.FormShow(Sender: TObject);
begin
  qryITUsers.Close;
  qryITUsers.Open;

  qryIssueTypes.Close;
  qryIssueTypes.Open;

  datIssueUsers.Close;
  datIssueUsers.Open;
end;

end.
