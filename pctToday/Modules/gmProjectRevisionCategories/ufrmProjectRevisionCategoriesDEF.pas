unit ufrmProjectRevisionCategoriesDEF;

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
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit;

type
  TfrmProjectRevisionTrackingDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsCategories: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlProjectRevisionTracking: TJvCaptionPanel;
    datCategories: TFDQuery;
    Label1: TLabel;
    edtName: TcxDBTextEdit;
    Label2: TLabel;
    mDescription: TcxDBMemo;
    Label3: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    Label4: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    qryProductLine: TFDQuery;
    dsProductLine: TDataSource;
    Label5: TLabel;
    cbProductLineID: TcxDBLookupComboBox;
    edtSequence: TcxDBCurrencyEdit;
    Label6: TLabel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datCategoriesNewRecord(DataSet: TDataSet);
  private
    FID: integer;
    FUserID: String;
    procedure SetID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmProjectRevisionTrackingDEF: TfrmProjectRevisionTrackingDEF;

implementation

uses udmProjectRevisionCategories;

{$R *.dfm}

procedure TfrmProjectRevisionTrackingDEF.acCancelExecute(Sender: TObject);
begin
  datCategories.Cancel;
end;

procedure TfrmProjectRevisionTrackingDEF.acNewExecute(Sender: TObject);
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
  datCategories.Insert;
  cbProductLineID.SetFocus;
end;

procedure TfrmProjectRevisionTrackingDEF.acSaveExecute(Sender: TObject);
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
end;

procedure TfrmProjectRevisionTrackingDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCategories.Active and (datCategories.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmProjectRevisionTrackingDEF.datCategoriesNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmProjectRevisionTrackingDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datCategories.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datCategories.Post
    else
      datCategories.Cancel;
  end;
end;

procedure TfrmProjectRevisionTrackingDEF.FormShow(Sender: TObject);
begin
  qryProductLine.Close;
  qryProductLine.Open();

  datCategories.Close;
  datCategories.ParamByName('ID').AsInteger := FID;
  datCategories.Open;

//  if FID = 0 then datCategories.Insert;
end;

procedure TfrmProjectRevisionTrackingDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmProjectRevisionTrackingDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



