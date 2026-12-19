unit ufrmOptionsMainCategories;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, dxUIAClasses,
  cxMemo, cxDropDownEdit;

type
  TfrmOptionsMainCategories = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsCategories: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvCategories: TcxGridDBTableView;
    lvCategories: TcxGridLevel;
    grdCategories: TcxGrid;
    tvCategoriesID: TcxGridDBColumn;
    tvCategoriesDescription: TcxGridDBColumn;
    tvCategoriesSelectionSort: TcxGridDBColumn;
    datCategories: TFDQuery;
    qryAlreadyExists: TFDQuery;
    tvCategoriesChoiceType: TcxGridDBColumn;
    tvCategoriesSelectorSortOrder: TcxGridDBColumn;
    tvCategoriesPMSortOrder: TcxGridDBColumn;
    tvCategoriesPurpose: TcxGridDBColumn;
    btnGold: TAction;
    qryAllowOptionsCategories: TFDQuery;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCategoriesBeforePost(DataSet: TDataSet);
    procedure btnGoldExecute(Sender: TObject);
    procedure tvCategoriesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FUserID: String;
    FAdmin:Boolean;
    function AlreadyExists(const aSubCategory: String): boolean;
    procedure SaveCategory;
    function AllowOptionsCategories(const aUserID: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmOptionsMainCategories: TfrmOptionsMainCategories;

implementation

{$R *.dfm}

uses udmCompanyOptions;

procedure TfrmOptionsMainCategories.acCancelExecute(Sender: TObject);
begin
  datCategories.Cancel;
  datCategories.CancelUpdates;
end;

procedure TfrmOptionsMainCategories.acNewExecute(Sender: TObject);
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
  if datCategories.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCategories.CancelUpdates;
  end;
  datCategories.Insert;
end;

procedure TfrmOptionsMainCategories.acSaveExecute(Sender: TObject);
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
  SaveCategory;
end;

procedure TfrmOptionsMainCategories.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datCategories.Active and ((datCategories.State in [dsEdit, dsInsert]) or (datCategories.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled) and FAdmin;
end;

function TfrmOptionsMainCategories.AllowOptionsCategories(
  const aUserID: String): boolean;
begin
  Result := False;
  qryAllowOptionsCategories.Close;
  qryAllowOptionsCategories.ParamByName('UserID').AsString := aUserID;
  qryAllowOptionsCategories.Open();
  if qryAllowOptionsCategories.RecordCount = 1 then
    Result := qryAllowOptionsCategories.FieldByName('AllowOptionsCategories').AsBoolean;
  qryAllowOptionsCategories.Close;
end;

function TfrmOptionsMainCategories.AlreadyExists(const aSubCategory: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Category').AsString := aSubCategory;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmOptionsMainCategories.btnGoldExecute(Sender: TObject);
begin
  if FAdmin then
    FAdmin := False
  else
    FAdmin := True;

  tvCategories.NewItemRow.Visible := FAdmin;
end;

procedure TfrmOptionsMainCategories.datCategoriesBeforePost(DataSet: TDataSet);
begin
  if (DataSet.State = dsInsert) and (AlreadyExists(DataSet.FieldByName('Description').AsString)) then
  begin
    MessageDlg('The Category already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmOptionsMainCategories.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
  if datCategories.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datCategories.CancelUpdates;
  end;
end;

procedure TfrmOptionsMainCategories.FormShow(Sender: TObject);
begin
  FAdmin := False;
  tvCategories.NewItemRow.Visible := False;
  btnGold.Enabled := AllowOptionsCategories(FUserID);

  datCategories.Close;
  datCategories.Open();
end;

procedure TfrmOptionsMainCategories.SaveCategory;
var
  iErrors: integer;
begin
  if datCategories.State in [dsEdit, dsInsert] then datCategories.Post;
  if datCategories.ChangeCount > 0 then
  begin
    dmCompanyOptions.conMPCS.StartTransaction;
    iErrors := datCategories.ApplyUpdates;
    if iErrors = 0 then
    begin
      datCategories.CommitUpdates;
      dmCompanyOptions.conMPCS.Commit;
    end
    else
    dmCompanyOptions.conMPCS.Rollback;
  end;
end;

procedure TfrmOptionsMainCategories.tvCategoriesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if FAdmin then
  begin
    if (AItem = tvCategoriesDescription) or
        (AItem = tvCategoriesPurpose) or
         (AItem = tvCategoriesSelectionSort) or
          (AItem = tvCategoriesChoiceType) or
            (AItem = tvCategoriesSelectorSortOrder) or
              (AItem = tvCategoriesPMSortOrder) then
      AAllow := True;
  end;
end;

end.
