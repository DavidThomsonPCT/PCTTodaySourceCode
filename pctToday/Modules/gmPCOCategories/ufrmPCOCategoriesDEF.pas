unit ufrmPCOCategoriesDEF;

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
  dxUIAClasses, cxCurrencyEdit, cxLabel;

type
  TfrmPCOCategoriesDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsPCOCategory: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlPCOCategories: TJvCaptionPanel;
    datPCOCategory: TFDQuery;
    cxLabel1: TcxLabel;
    edtName: TcxDBTextEdit;
    edtSequence: TcxDBCurrencyEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtLoggedDate: TcxDBDateEdit;
    edtLoggedBy: TcxDBTextEdit;
    qryAlreadyExists: TFDQuery;
    cxLabel5: TcxLabel;
    mDescription: TcxDBMemo;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPCOCategoryNewRecord(DataSet: TDataSet);
    procedure datPCOCategoryBeforePost(DataSet: TDataSet);
  private
    FCategoryID: integer;
    FUserID: String;
    function AlreadyExists(const aName: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property CategoryID: integer read FCategoryID write FCategoryID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPCOCategoriesDEF: TfrmPCOCategoriesDEF;

implementation

uses udmPCOCategories;

{$R *.dfm}

procedure TfrmPCOCategoriesDEF.acCancelExecute(Sender: TObject);
begin
  datPCOCategory.Cancel;
end;

procedure TfrmPCOCategoriesDEF.acNewExecute(Sender: TObject);
begin
  if datPCOCategory.State in [dsEdit, dsInsert] then datPCOCategory.Post;
  datPCOCategory.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmPCOCategoriesDEF.acSaveExecute(Sender: TObject);
begin
  if datPCOCategory.State in [dsEdit, dsInsert] then datPCOCategory.Post;
end;

procedure TfrmPCOCategoriesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datPCOCategory.Active and (datPCOCategory.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmPCOCategoriesDEF.AlreadyExists(
  const aName: String): boolean;
begin
  Result :=  False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Name').AsString := aName;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
    Result := qryAlreadyExists.FieldByName('Found').AsInteger <> 0;
  qryAlreadyExists.Close;
end;

procedure TfrmPCOCategoriesDEF.datPCOCategoryBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Category already Exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPCOCategoriesDEF.datPCOCategoryNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmPCOCategoriesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datPCOCategory.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datPCOCategory.Post
    else
      datPCOCategory.Cancel;
  end;
end;

procedure TfrmPCOCategoriesDEF.FormShow(Sender: TObject);
begin
  datPCOCategory.Close;
  datPCOCategory.ParamByName('CategoryID').AsInteger := FCategoryID;
  datPCOCategory.Open;

  if FCategoryID = 0 then datPCOCategory.Insert;
end;

end.

