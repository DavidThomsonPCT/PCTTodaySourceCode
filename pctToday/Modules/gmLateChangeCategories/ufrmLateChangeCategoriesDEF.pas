unit ufrmLateChangeCategoriesDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxGraphics, cxStyles, ShellAPI, System.UITypes,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxMemo, cxDBEdit, cxDropDownEdit, cxMaskEdit,
  cxCurrencyEdit, cxContainer, cxLabel, StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, uGASBinder, DateUtils,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses;

type
  TfrmLateChangeCategoriesDEF = class(TForm)
    pnlJobInfo: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    dsLateChangeCategory: TDataSource;
    datLateChangeCategory: TFDQuery;
    cxLabel1: TcxLabel;
    edtDescription: TcxDBTextEdit;
    qryAlreadyExists: TFDQuery;
    ToolButton3: TToolButton;
    acNew: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datLateChangeCategoryBeforePost(DataSet: TDataSet);
    procedure acNewExecute(Sender: TObject);
  private
    { Private declarations }
    FID: integer;
    procedure GetData(const aID: integer);
    function AlreadyExists(const aDescription: String): boolean;
  public
    { Public declarations }
    property ID: integer read FID write FID;
  end;

var
  frmLateChangeCategoriesDEF: TfrmLateChangeCategoriesDEF;

implementation

uses
  udmLateChangeCategories;

  {$R *.dfm}

procedure TfrmLateChangeCategoriesDEF.acCancelExecute(Sender: TObject);
begin
  datLateChangeCategory.Cancel;
end;

procedure TfrmLateChangeCategoriesDEF.acNewExecute(Sender: TObject);
begin
  if datLateChangeCategory.State in [dsEdit, dsInsert] then datLateChangeCategory.Post;
  datLateChangeCategory.Insert;
  edtDescription.SetFocus;
end;

procedure TfrmLateChangeCategoriesDEF.acSaveExecute(Sender: TObject);
begin
  if datLateChangeCategory.State in [dsEdit, dsInsert] then datLateChangeCategory.Post;
end;

procedure TfrmLateChangeCategoriesDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datLateChangeCategory.Active and (datLateChangeCategory.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmLateChangeCategoriesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datLateChangeCategory.Active and (datLateChangeCategory.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmLateChangeCategoriesDEF.AlreadyExists(
  const aDescription: String): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open();
  if (qryAlreadyExists.RecordCount = 1) and (qryAlreadyExists.FieldByName('RecordsFound').AsInteger > 0) then
  begin
    Result := True;
  end;
  qryAlreadyExists.Close;
end;

procedure TfrmLateChangeCategoriesDEF.datLateChangeCategoryBeforePost(
  DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Description').AsString) = 0 then
  begin
    MessageDlg('Category cannot be blank.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmLateChangeCategoriesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datLateChangeCategory.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datLateChangeCategory.State in [dsEdit, dsInsert]) then datLateChangeCategory.Post;
    end
    else
    begin
      datLateChangeCategory.Cancel;
    end;
  end;
end;

procedure TfrmLateChangeCategoriesDEF.FormShow(Sender: TObject);
begin
  GetData(FID);
  edtDescription.SetFocus;
end;

procedure TfrmLateChangeCategoriesDEF.GetData(const aID: integer);
begin
  datLateChangeCategory.Close;
  datLateChangeCategory.ParamByName('ID').AsInteger := aID;
  datLateChangeCategory.Open;
end;

end.

