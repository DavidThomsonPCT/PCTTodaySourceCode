unit ufrmPCOTasksDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses, cxLabel, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmPCOTasksDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsPCOTasks: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlPCOTasks: TJvCaptionPanel;
    datPCOTasks: TFDQuery;
    qryPCOCategories: TFDQuery;
    dsPCOCategories: TDataSource;
    cbPCOCategoryID: TcxDBLookupComboBox;
    cxLabel1: TcxLabel;
    edtDescription: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtLoggedDate: TcxDBDateEdit;
    edtLoggedBy: TcxDBTextEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPCOTasksNewRecord(DataSet: TDataSet);
  private
    FTaskID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property TaskID: integer read FTaskID write FTaskID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPCOTasksDEF: TfrmPCOTasksDEF;

implementation

uses udmPCOTasks;

{$R *.dfm}

procedure TfrmPCOTasksDEF.acCancelExecute(Sender: TObject);
begin
  datPCOTasks.Cancel;
end;

procedure TfrmPCOTasksDEF.acNewExecute(Sender: TObject);
begin
  if datPCOTasks.State in [dsEdit, dsInsert] then datPCOTasks.Post;
  datPCOTasks.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmPCOTasksDEF.acSaveExecute(Sender: TObject);
begin
  if datPCOTasks.State in [dsEdit, dsInsert] then datPCOTasks.Post;
end;

procedure TfrmPCOTasksDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datPCOTasks.Active and (datPCOTasks.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPCOTasksDEF.datPCOTasksNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmPCOTasksDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datPCOTasks.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datPCOTasks.Post
    else
      datPCOTasks.Cancel;
  end;
end;

procedure TfrmPCOTasksDEF.FormShow(Sender: TObject);
begin
  qryPCOCategories.Close;
  qryPCOCategories.Open();

  datPCOTasks.Close;
  datPCOTasks.ParamByName('TaskID').AsInteger := FTaskID;
  datPCOTasks.Open;

  if FTaskID = 0 then datPCOTasks.Insert;
end;


end.




