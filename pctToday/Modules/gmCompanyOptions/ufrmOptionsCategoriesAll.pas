unit ufrmOptionsCategoriesAll;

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
  Vcl.StdCtrls, cxDBLookupComboBox, Vcl.Menus;

type
  TfrmOptionsCategoriesAll = class(TForm)
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsAllCategories: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvCategories: TcxGridDBTableView;
    lvCategories: TcxGridLevel;
    grdCategories: TcxGrid;
    datAllCategories: TFDQuery;
    btnMainCategories: TButton;
    btnSubCategories: TButton;
    qryMainCategories: TFDQuery;
    dsMainCategories: TDataSource;
    qrySubOptions: TFDQuery;
    dsSubOptions: TDataSource;
    tvCategoriesOptionsCategoriesID: TcxGridDBColumn;
    tvCategoriesOptionsSubCategoriesID: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    btnGeneralCategories: TButton;
    qryGeneralCategories: TFDQuery;
    dsGeneralCategories: TDataSource;
    tvCategoriesGeneralCategoryID: TcxGridDBColumn;
    tvCategoriesID: TcxGridDBColumn;
    tvCategoriesCompanyOptions: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    ViewOptions1: TMenuItem;
    tvCategoriesPurpose: TcxGridDBColumn;
    btnGold: TAction;
    qryAllowOptionsCategories: TFDQuery;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure btnMainCategoriesClick(Sender: TObject);
    procedure btnSubCategoriesClick(Sender: TObject);
    procedure btnGeneralCategoriesClick(Sender: TObject);
    procedure tvCategoriesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ViewOptions1Click(Sender: TObject);
    procedure btnGoldExecute(Sender: TObject);
    procedure datAllCategoriesBeforePost(DataSet: TDataSet);
  private
    FUserID: String;
    FAdmin:Boolean;
    function AlreadyExists(const aGeneralCategoryID, aMainCategoryID,
      aSubCategoryID: integer): boolean;
    procedure SaveCategory;
    function AllowOptionsCategories(const aUserID: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmOptionsCategoriesAll: TfrmOptionsCategoriesAll;

implementation

{$R *.dfm}

uses udmCompanyOptions, ufrmOptionsMainCategories, ufrmOptionsSubCategories,
  ufrmOptionsGeneralCategories, ufrmCategoryOptions;

procedure TfrmOptionsCategoriesAll.acCancelExecute(Sender: TObject);
begin
  datAllCategories.Cancel;
  datAllCategories.CancelUpdates;
end;

procedure TfrmOptionsCategoriesAll.acNewExecute(Sender: TObject);
begin
  if datAllCategories.State in [dsEdit, dsInsert] then datAllCategories.Post;
  if datAllCategories.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datAllCategories.CancelUpdates;
  end;
  datAllCategories.Insert;
end;

procedure TfrmOptionsCategoriesAll.acSaveExecute(Sender: TObject);
begin
  if datAllCategories.State in [dsEdit, dsInsert] then datAllCategories.Post;
  SaveCategory;
end;

procedure TfrmOptionsCategoriesAll.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datAllCategories.Active and ((datAllCategories.State in [dsEdit, dsInsert]) or (datAllCategories.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmOptionsCategoriesAll.AllowOptionsCategories(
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

function TfrmOptionsCategoriesAll.AlreadyExists(const aGeneralCategoryID,
  aMainCategoryID, aSubCategoryID: integer): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('GeneralCategoryID').AsInteger := aGeneralCategoryID;
  qryAlreadyExists.ParamByName('MainCategoryID').AsInteger := aMainCategoryID;
  qryAlreadyExists.ParamByName('SubCategoryID').AsInteger := aSubCategoryID;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmOptionsCategoriesAll.btnMainCategoriesClick(
  Sender: TObject);
var
  frmOptionsMainCategories: TfrmOptionsMainCategories;
begin
  frmOptionsMainCategories := TfrmOptionsMainCategories.Create(Self);
  try
    frmOptionsMainCategories.ShowModal;
  finally
    frmOptionsMainCategories.Release;
    frmOptionsMainCategories.Close;

    qrySubOptions.Close;
    qryMainCategories.Close;

    qryGeneralCategories.Open();
    qrySubOptions.Open();
    qryMainCategories.Open();

    datAllCategories.Close;
    datAllCategories.Open();
  end;
end;

procedure TfrmOptionsCategoriesAll.btnGeneralCategoriesClick(
  Sender: TObject);
var
  frmOptionsGeneralCategories: TfrmOptionsGeneralCategories;
begin
  frmOptionsGeneralCategories := TfrmOptionsGeneralCategories.Create(Self);
  try
    frmOptionsGeneralCategories.ShowModal;
  finally
    frmOptionsGeneralCategories.Release;

    qryGeneralCategories.Close;
    qrySubOptions.Close;
    qryMainCategories.Close;

    qryGeneralCategories.Open();
    qrySubOptions.Open();
    qryMainCategories.Open();

    datAllCategories.Close;
    datAllCategories.Open();
  end;
end;

procedure TfrmOptionsCategoriesAll.btnGoldExecute(Sender: TObject);
begin
  if FAdmin then
    FAdmin := False
  else
    FAdmin := True;

  btnGeneralCategories.Enabled := FAdmin;
  btnMainCategories.Enabled := FAdmin;
  btnSubCategories.Enabled := FAdmin;
  tvCategories.NewItemRow.Visible := FAdmin;
end;

procedure TfrmOptionsCategoriesAll.btnSubCategoriesClick(
  Sender: TObject);
var
  frmOptionsSubCategories: TfrmOptionsSubCategories;
begin
  frmOptionsSubCategories := TfrmOptionsSubCategories.Create(Self);
  try
    frmOptionsSubCategories.ShowModal;
  finally
    frmOptionsSubCategories.Release;

    qryGeneralCategories.Close;
    qrySubOptions.Close;
    qryMainCategories.Close;

    qryGeneralCategories.Open();
    qrySubOptions.Open();
    qryMainCategories.Open();

    datAllCategories.Close;
    datAllCategories.Open();
  end;
end;

procedure TfrmOptionsCategoriesAll.datAllCategoriesBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.State = dsInsert then
  begin
    if AlreadyExists(
        DataSet.FieldByName('GeneralCategoryID').AsInteger,
         DataSet.FieldByName('MainCategoryID').AsInteger,
          DataSet.FieldByName('SubCategoryID').AsInteger) then
    begin
      MessageDlg('This General / Main / Sub Category already exists.', mtError, [mbOK], 0);
      Abort;
    end;
  end;
end;

procedure TfrmOptionsCategoriesAll.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datAllCategories.State in [dsEdit, dsInsert] then datAllCategories.Post;
  if datAllCategories.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCategory
    else
      datAllCategories.CancelUpdates;
  end;
end;

procedure TfrmOptionsCategoriesAll.FormShow(Sender: TObject);
begin
  FAdmin := False;
  btnGeneralCategories.Enabled := False;
  btnMainCategories.Enabled := False;
  btnSubCategories.Enabled := False;
  tvCategories.NewItemRow.Visible := False;

  btnGold.Enabled := AllowOptionsCategories(FUserID);

  qryGeneralCategories.Close;
  qrySubOptions.Close;
  qryMainCategories.Close;

  qryGeneralCategories.Open();
  qrySubOptions.Open();
  qryMainCategories.Open();

  datAllCategories.Close;
  datAllCategories.Open();
end;

procedure TfrmOptionsCategoriesAll.SaveCategory;
var
  iErrors: integer;
begin
  if datAllCategories.State in [dsEdit, dsInsert] then datAllCategories.Post;
  if datAllCategories.ChangeCount > 0 then
  begin
    dmCompanyOptions.conMPCS.StartTransaction;
    iErrors := datAllCategories.ApplyUpdates;
    if iErrors = 0 then
    begin
      datAllCategories.CommitUpdates;
      dmCompanyOptions.conMPCS.Commit;
    end
    else
    begin
      MessageDlg('Cannot Duplicate General/Main/Sub Categories', mtError, [mbOK], 0);
      dmCompanyOptions.conMPCS.Rollback;
    end;
  end;
end;

procedure TfrmOptionsCategoriesAll.tvCategoriesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if FAdmin then
  begin
    if (AItem = tvCategoriesGeneralCategoryID) or
        (AItem = tvCategoriesOptionsCategoriesID) or
         (AItem = tvCategoriesOptionsSubCategoriesID) or
          (AItem = tvCategoriesPurpose) then
      AAllow := True;
    end;
end;

procedure TfrmOptionsCategoriesAll.ViewOptions1Click(Sender: TObject);
var
  iRecordID : Integer;
  frmCategoryOptions : TfrmCategoryOptions;
  sCategoriesID : String;
begin
  if tvCategories.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvCategories.Controller.SelectedRecords[0].RecordIndex;
  sCategoriesID := VarToStr(tvCategories.DataController.GetValue(iRecordID, tvCategoriesID.Index));

  frmCategoryOptions := TfrmCategoryOptions.Create(Self);
  try
    frmCategoryOptions.CategoriesID := StrToIntDef(sCategoriesID,0);
    frmCategoryOptions.ShowModal;
  finally
    frmCategoryOptions.Free;
  end;
  tvCategories.DataController.Search.Locate(tvCategoriesID.Index, sCategoriesID);
  Screen.Cursor := crDefault;
end;

end.

