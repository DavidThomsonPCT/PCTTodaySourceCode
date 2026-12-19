unit ufrmOptionChoiceSelectionsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, cxLabel, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxMemo, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxCurrencyEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, JvExControls,
  JvLabel, JvDBControls, Vcl.Grids, Vcl.DBGrids, System.UITypes, cxCalendar,
  cxCheckBox, dxBarBuiltInMenu, cxPC;

type
  TNotifyEvent = procedure(Sender: TObject) of object;

type
  TfrmOptionChoiceSelectionsDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    Panel1: TPanel;
    cxLabel1: TcxLabel;
    edtBuilderName: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtProjectName: TcxDBTextEdit;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    cxLabel3: TcxLabel;
    edtOptionCode: TcxDBTextEdit;
    datOptionsCabinets: TFDQuery;
    dsOptionsCabinets: TDataSource;
    cbOptionsCategoryID: TcxDBLookupComboBox;
    cxLabel4: TcxLabel;
    qryOptionsCategories: TFDQuery;
    dsOptionsCategories: TDataSource;
    cxLabel5: TcxLabel;
    mDescription: TcxDBMemo;
    acSelections: TAction;
    datSelections1: TFDQuery;
    dsSelections1: TDataSource;
    datSelections2: TFDQuery;
    dsSelections2: TDataSource;
    cxLabel8: TcxLabel;
    edtLoggedDate: TcxDBDateEdit;
    cxLabel9: TcxLabel;
    edtInActiveDate: TcxDBDateEdit;
    cbHasQty: TcxDBCheckBox;
    cbHasLocation: TcxDBCheckBox;
    cxLabel10: TcxLabel;
    edtSortOrder: TcxDBCurrencyEdit;
    cxPageControl1: TcxPageControl;
    tsChoices: TcxTabSheet;
    tsFinishes: TcxTabSheet;
    cxLabel6: TcxLabel;
    edtChoice1: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edtChoice2: TcxDBTextEdit;
    grdSelections1: TcxGrid;
    tvSelections1: TcxGridDBTableView;
    tvSelections1ID: TcxGridDBColumn;
    tvSelections1OptionsCabinetID: TcxGridDBColumn;
    tvSelections1Selection1: TcxGridDBColumn;
    lvSelections1: TcxGridLevel;
    grdSelections2: TcxGrid;
    tvSelections2: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    lvSelections2: TcxGridLevel;
    btnAddChoices: TButton;
    qryWoodFinish: TFDQuery;
    dsWoodFinish: TDataSource;
    qryDoorStyle: TFDQuery;
    dsDoorStyle: TDataSource;
    datFinishSelections1: TFDQuery;
    dsFinishSelections1: TDataSource;
    datFinishSelections2: TFDQuery;
    dsFinishSelections2: TDataSource;
    grdFinishSelections1: TcxGrid;
    tvFinishSelections1: TcxGridDBTableView;
    tvFinishSelections1ID: TcxGridDBColumn;
    tvFinishSelections1OptionsCabinetID: TcxGridDBColumn;
    tvFinishSelections1Selection1: TcxGridDBColumn;
    lvFinishSelections1: TcxGridLevel;
    grdFinishSelections2: TcxGrid;
    tvFinishSelections2: TcxGridDBTableView;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    lvFinishSelections2: TcxGridLevel;
    btnAddFinish: TButton;
    acFinishSelections: TAction;
    cxLabel11: TcxLabel;
    cbOptionsSubCategoryID: TcxDBLookupComboBox;
    qryOptionsSubCategories: TFDQuery;
    dsOptionsSubCategories: TDataSource;
    btnRepeatableOption: TButton;
    cmdCopyOptionsSelections: TFDCommand;
    acRepeatable: TAction;
    tsHardware: TcxTabSheet;
    qryHardwareStyleSizes: TFDQuery;
    dsHardwareStyleSizes: TDataSource;
    qryHardwareFinishes: TFDQuery;
    dsHardwareFinishes: TDataSource;
    datHardwareSelections1: TFDQuery;
    dsHardwareSelections1: TDataSource;
    datHardwareSelections2: TFDQuery;
    dsHardwareSelections2: TDataSource;
    grdHardwareSelections1: TcxGrid;
    tvHardwareSelections1: TcxGridDBTableView;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    lvHardwareSelections1: TcxGridLevel;
    grdHardwareSelections2: TcxGrid;
    tvHardwareSelections2: TcxGridDBTableView;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    lvHardwareSelections2: TcxGridLevel;
    acHardwareSelections: TAction;
    Button1: TButton;
    cbDisabled: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datOptionsCabinetsNewRecord(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure edtOptionCodeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnNewClick(Sender: TObject);
    procedure datSelections1NewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSelectionsExecute(Sender: TObject);
    procedure acFinishSelectionsExecute(Sender: TObject);
    procedure cbOptionsCategoryIDExit(Sender: TObject);
    procedure acRepeatableExecute(Sender: TObject);
    procedure acHardwareSelectionsExecute(Sender: TObject);
    procedure datOptionsCabinetsAfterPost(DataSet: TDataSet);
  private
    FProjectID: integer;
    FOptionsCabinetsID: Integer;
    FOnNotify: TNotifyEvent;
    FUserID: String;
    FOptionsCategoryID: integer;
    procedure GetOptionsCabinets(const aOptionsCabinetID: integer);
    { Private declarations }
  public
    { Public declarations }
    property OptionsCabinetID: Integer read FOptionsCabinetsID write FOptionsCabinetsID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
    property OptionsCategoryID: integer read FOptionsCategoryID write FOptionsCategoryID;
    property OnNotify: TNotifyEvent read FOnNotify write FOnNotify;
  end;

var
  frmOptionChoiceSelectionsDEF: TfrmOptionChoiceSelectionsDEF;

implementation

{$R *.dfm}

uses udmOptions, ufrmRepeatableCount;

procedure TfrmOptionChoiceSelectionsDEF.acCancelExecute(Sender: TObject);
begin
  datOptionsCabinets.Cancel;
  datSelections1.Cancel;
  datSelections2.Cancel;
  datFinishSelections1.Cancel;
  datFinishSelections2.Cancel;
  datHardwareSelections1.Cancel;
  datHardwareSelections2.Cancel;

  GetOptionsCabinets(FOptionsCabinetsID);
end;

procedure TfrmOptionChoiceSelectionsDEF.acSelectionsExecute(Sender: TObject);
begin
  if datSelections1.State in [dsEdit, dsinsert] then datSelections1.Post;
  if datSelections2.State in [dsEdit, dsinsert] then datSelections2.Post;
  if Assigned(FOnNotify) then FOnNotify(Self);
end;

procedure TfrmOptionChoiceSelectionsDEF.acFinishSelectionsExecute(
  Sender: TObject);
begin
  if datFinishSelections1.State in [dsEdit, dsinsert] then datFinishSelections1.Post;
  if datFinishSelections2.State in [dsEdit, dsinsert] then datFinishSelections2.Post;
  if Assigned(FOnNotify) then FOnNotify(Self);
end;

procedure TfrmOptionChoiceSelectionsDEF.acHardwareSelectionsExecute(
  Sender: TObject);
begin
  if datHardwareSelections1.State in [dsEdit, dsinsert] then datHardwareSelections1.Post;
  if datHardwareSelections2.State in [dsEdit, dsinsert] then datHardwareSelections2.Post;
  if Assigned(FOnNotify) then FOnNotify(Self);
end;

procedure TfrmOptionChoiceSelectionsDEF.acRepeatableExecute(Sender: TObject);
var
  frmRepeatableCount: TfrmRepeatableCount;
  iCopies: integer;
begin
  iCopies := 0;
  if (MessageDlg('Have all the Selections/Choices been assigned to the Option?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    frmRepeatableCount := TfrmRepeatableCount.Create(Self);
    try
      frmRepeatableCount.ShowModal;
    finally
      iCopies := frmRepeatableCount.Copies;
      frmRepeatableCount.Release;
    end;
    if iCopies > 0 then
    begin
      cmdCopyOptionsSelections.ParamByName('NoOfCopies').AsInteger := iCopies;
      cmdCopyOptionsSelections.ParamByName('OptionsCabinetsID').AsInteger := FOptionsCabinetsID;
      cmdCopyOptionsSelections.ParamByName('UserID').AsString := FUserID;
      cmdCopyOptionsSelections.Execute();
    end;
  end;
end;

procedure TfrmOptionChoiceSelectionsDEF.acSaveExecute(Sender: TObject);
begin
  if datOptionsCabinets.State in [dsEdit, dsinsert] then datOptionsCabinets.Post;
  if datSelections1.State in [dsEdit, dsinsert] then datSelections1.Post;
  if datSelections2.State in [dsEdit, dsinsert] then datSelections2.Post;
  if datFinishSelections1.State in [dsEdit, dsinsert] then datFinishSelections1.Post;
  if datFinishSelections2.State in [dsEdit, dsinsert] then datFinishSelections2.Post;
  if datHardwareSelections1.State in [dsEdit, dsinsert] then datHardwareSelections1.Post;
  if datHardwareSelections2.State in [dsEdit, dsinsert] then datHardwareSelections2.Post;

  GetOptionsCabinets(FOptionsCabinetsID);

  if Assigned(FOnNotify) then FOnNotify(Self);
end;

procedure TfrmOptionChoiceSelectionsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOptionsCabinets.Active and (datOptionsCabinets.State in [dsEdit, dsInsert])) or
     (datSelections1.Active and (datSelections1.State in [dsEdit, dsInsert])) or
      (datSelections2.Active and (datSelections2.State in [dsEdit, dsInsert])) or
       (datFinishSelections1.Active and (datFinishSelections1.State in [dsEdit, dsInsert])) or
        (datFinishSelections2.Active and (datFinishSelections2.State in [dsEdit, dsInsert])) or
         (datHardwareSelections1.Active and (datHardwareSelections1.State in [dsEdit, dsInsert])) or
          (datHardwareSelections2.Active and (datHardwareSelections2.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
  acRepeatable.Enabled := not(acSave.Enabled);

  acSelections.Enabled :=
     (datSelections1.Active and (datSelections1.State in [dsEdit, dsInsert])) or
      (datSelections2.Active and (datSelections2.State in [dsEdit, dsInsert]));

  acFinishSelections.Enabled :=
     (datFinishSelections1.Active and (datFinishSelections1.State in [dsEdit, dsInsert])) or
      (datFinishSelections2.Active and (datFinishSelections2.State in [dsEdit, dsInsert]));

  acHardwareSelections.Enabled :=
     (datHardwareSelections1.Active and (datHardwareSelections1.State in [dsEdit, dsInsert])) or
      (datHardwareSelections2.Active and (datHardwareSelections2.State in [dsEdit, dsInsert]));
end;

procedure TfrmOptionChoiceSelectionsDEF.btnNewClick(Sender: TObject);
begin
  datSelections1.Close;
  datSelections2.Close;
  datFinishSelections1.Close;
  datFinishSelections2.Close;
  datHardwareSelections1.Close;
  datHardwareSelections2.Close;

  if datOptionsCabinets.State in [dsEdit, dsinsert] then datOptionsCabinets.Post;
  datOptionsCabinets.Insert;
  ToolBar1.SetFocus;
end;

procedure TfrmOptionChoiceSelectionsDEF.cbOptionsCategoryIDExit(
  Sender: TObject);
var
  iOptionsCategoryID: Integer;
begin
  iOptionsCategoryID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  if iOptionsCategoryID = 2 then
    cxPageControl1.ActivePage := tsFinishes
  else
  if iOptionsCategoryID = 3 then
    cxPageControl1.ActivePage := tsHardware
  else
    cxPageControl1.ActivePage := tsChoices;

//  qryOptionsSubCategories.Close;
//  qryOptionsSubCategories.ParamByName('OptionsCategoriesID').AsInteger := iOptionsCategoryID;
//  qryOptionsSubCategories.Open();
end;

procedure TfrmOptionChoiceSelectionsDEF.datOptionsCabinetsAfterPost(
  DataSet: TDataSet);
begin
  FOptionsCabinetsID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmOptionChoiceSelectionsDEF.datOptionsCabinetsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('Disabled').AsBoolean := False;
end;

procedure TfrmOptionChoiceSelectionsDEF.datSelections1NewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('OptionsCabinetsID').AsInteger := FOptionsCabinetsID;
end;

procedure TfrmOptionChoiceSelectionsDEF.edtOptionCodeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmOptionChoiceSelectionsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datOptionsCabinets.State in [dsEdit, dsinsert]) or
      (datSelections1.State in [dsEdit, dsinsert]) or
       (datSelections2.State in [dsEdit, dsinsert]) or
        (datFinishSelections1.State in [dsEdit, dsinsert]) or
         (datFinishSelections2.State in [dsEdit, dsinsert]) or
          (datHardwareSelections1.State in [dsEdit, dsinsert]) or
           (datHardwareSelections2.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      acSave.Execute;
    end
    else
    begin
      acCancel.Execute;
    end;
  end;
end;

procedure TfrmOptionChoiceSelectionsDEF.FormShow(Sender: TObject);
begin
  cxPageControl1.HideTabs := True;

  if FOptionsCategoryID = 2 then
    cxPageControl1.ActivePage := tsFinishes
  else
  if FOptionsCategoryID = 3 then
    cxPageControl1.ActivePage := tsHardware
  else
    cxPageControl1.ActivePage := tsChoices;

  qryOptionsCategories.Close;
  qryOptionsCategories.Open();

  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open();

  qryWoodFinish.Close;
  qryWoodFinish.ParamByName('BuilderID').AsInteger := qryProjectInfo.FieldByName('BuilderID').AsInteger;
  qryWoodFinish.Open();

  qryDoorStyle.Close;
  qryDoorStyle.ParamByName('BuilderID').AsInteger := qryProjectInfo.FieldByName('BuilderID').AsInteger;
  qryDoorStyle.Open();

  qryHardwareStyleSizes.Close;
  qryHardwareStyleSizes.Open();

  qryHardwareFinishes.Close;
  qryHardwareFinishes.Open();

  qryOptionsSubCategories.Close;
  qryOptionsSubCategories.Open();

  GetOptionsCabinets(FOptionsCabinetsID);
end;

procedure TfrmOptionChoiceSelectionsDEF.GetOptionsCabinets(
  const aOptionsCabinetID: integer);
begin
  datOptionsCabinets.Close;
  datOptionsCabinets.ParamByName('OptionsCabinetsID').AsInteger := aOptionsCabinetID;
  datOptionsCabinets.Open();

  if datOptionsCabinets.RecordCount > 0 then
  begin
    datSelections1.Close;
    datSelections1.ParamByName('OptionsCabinetsID').AsInteger := aOptionsCabinetID;
    datSelections1.Open();

    datSelections2.Close;
    datSelections2.ParamByName('OptionsCabinetsID').AsInteger := aOptionsCabinetID;
    datSelections2.Open();

    datFinishSelections1.Close;
    datFinishSelections1.ParamByName('OptionsCabinetsID').AsInteger := aOptionsCabinetID;
    datFinishSelections1.Open();

    datFinishSelections2.Close;
    datFinishSelections2.ParamByName('OptionsCabinetsID').AsInteger := aOptionsCabinetID;
    datFinishSelections2.Open();

    datHardwareSelections1.Close;
    datHardwareSelections1.ParamByName('OptionsCabinetsID').AsInteger := aOptionsCabinetID;
    datHardwareSelections1.Open();

    datHardwareSelections2.Close;
    datHardwareSelections2.ParamByName('OptionsCabinetsID').AsInteger := aOptionsCabinetID;
    datHardwareSelections2.Open();
  end;
end;

end.
