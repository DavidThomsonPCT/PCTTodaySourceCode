unit ufrmOptionFinishSelectionsDEF;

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
  cxCheckBox;

type
  TNotifyEvent = procedure(Sender: TObject) of object;

type
  TfrmOptionFinishSelectionsDEF = class(TForm)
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
    tvFinishSelections1: TcxGridDBTableView;
    lvFinishSelections1: TcxGridLevel;
    grdFinishSelections1: TcxGrid;
    tvFinishSelections1OptionsCabinetID: TcxGridDBColumn;
    tvFinishSelections1Selection1: TcxGridDBColumn;
    btnAddChoices: TButton;
    acSelections: TAction;
    datFinishSelections1: TFDQuery;
    dsFinishSelections1: TDataSource;
    tvFinishSelections1ID: TcxGridDBColumn;
    datFinishSelections2: TFDQuery;
    dsFinishSelections2: TDataSource;
    grdFinishSelections2: TcxGrid;
    tvFinishSelections2: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    lvFinishSelections2: TcxGridLevel;
    cxLabel8: TcxLabel;
    edtLoggedDate: TcxDBDateEdit;
    cxLabel9: TcxLabel;
    edtInActiveDate: TcxDBDateEdit;
    cbHasQty: TcxDBCheckBox;
    cbHasLocation: TcxDBCheckBox;
    cxLabel10: TcxLabel;
    edtSortOrder: TcxDBCurrencyEdit;
    qryWoodFinish: TFDQuery;
    dsWoodFinish: TDataSource;
    qryDoorStyle: TFDQuery;
    dsDoorStyle: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datOptionsCabinetsNewRecord(DataSet: TDataSet);
    procedure datOptionsCabinetsAfterPost(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure edtOptionCodeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnNewClick(Sender: TObject);
    procedure datFinishSelections1NewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSelectionsExecute(Sender: TObject);
  private
    FProjectID: integer;
    FOptionsCabinetsID: Integer;
    FOnNotify: TNotifyEvent;
    FUserID: String;
    procedure GetOptionsCabinets(const aOptionsCabinetID: integer);
    { Private declarations }
  public
    { Public declarations }
    property OptionsCabinetID: Integer read FOptionsCabinetsID write FOptionsCabinetsID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
    property OnNotify: TNotifyEvent read FOnNotify write FOnNotify;
  end;

var
  frmOptionFinishSelectionsDEF: TfrmOptionFinishSelectionsDEF;

implementation

{$R *.dfm}

uses udmOptions;

procedure TfrmOptionFinishSelectionsDEF.acCancelExecute(Sender: TObject);
begin
  datOptionsCabinets.Cancel;
  datFinishSelections1.Cancel;
  datFinishSelections2.Cancel;

  GetOptionsCabinets(FOptionsCabinetsID);
end;

procedure TfrmOptionFinishSelectionsDEF.acSelectionsExecute(Sender: TObject);
begin
  if datFinishSelections1.State in [dsEdit, dsinsert] then datFinishSelections1.Post;
  if datFinishSelections2.State in [dsEdit, dsinsert] then datFinishSelections2.Post;
  if Assigned(FOnNotify) then FOnNotify(Self);
end;

procedure TfrmOptionFinishSelectionsDEF.acSaveExecute(Sender: TObject);
begin
  if datOptionsCabinets.State in [dsEdit, dsinsert] then datOptionsCabinets.Post;
  if datFinishSelections1.State in [dsEdit, dsinsert] then datFinishSelections1.Post;
  if datFinishSelections2.State in [dsEdit, dsinsert] then datFinishSelections2.Post;

  GetOptionsCabinets(FOptionsCabinetsID);

  if Assigned(FOnNotify) then FOnNotify(Self);
end;

procedure TfrmOptionFinishSelectionsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOptionsCabinets.Active and (datOptionsCabinets.State in [dsEdit, dsInsert])) or
     (datFinishSelections1.Active and (datFinishSelections1.State in [dsEdit, dsInsert])) or
      (datFinishSelections2.Active and (datFinishSelections2.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);

  acSelections.Enabled :=
     (datFinishSelections1.Active and (datFinishSelections1.State in [dsEdit, dsInsert])) or
      (datFinishSelections2.Active and (datFinishSelections2.State in [dsEdit, dsInsert]));
end;

procedure TfrmOptionFinishSelectionsDEF.btnNewClick(Sender: TObject);
begin
  datFinishSelections1.Close;
  datFinishSelections2.Close;
  if datOptionsCabinets.State in [dsEdit, dsinsert] then datOptionsCabinets.Post;
  datOptionsCabinets.Insert;
  ToolBar1.SetFocus;
end;

procedure TfrmOptionFinishSelectionsDEF.datOptionsCabinetsAfterPost(
  DataSet: TDataSet);
begin
  FOptionsCabinetsID := DataSet.FieldByName('ID').AsInteger;

  datFinishSelections1.Close;
  datFinishSelections1.ParamByName('OptionsCabinetsID').AsInteger := FOptionsCabinetsID;
  datFinishSelections1.Open();

  datFinishSelections2.Close;
  datFinishSelections2.ParamByName('OptionsCabinetsID').AsInteger := FOptionsCabinetsID;
  datFinishSelections2.Open();
end;

procedure TfrmOptionFinishSelectionsDEF.datOptionsCabinetsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmOptionFinishSelectionsDEF.datFinishSelections1NewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('OptionsCabinetsID').AsInteger := FOptionsCabinetsID;
end;

procedure TfrmOptionFinishSelectionsDEF.edtOptionCodeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmOptionFinishSelectionsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datOptionsCabinets.State in [dsEdit, dsinsert]) or
      (datFinishSelections1.State in [dsEdit, dsinsert]) or
       (datFinishSelections2.State in [dsEdit, dsinsert]) then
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

procedure TfrmOptionFinishSelectionsDEF.FormShow(Sender: TObject);
begin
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

  GetOptionsCabinets(FOptionsCabinetsID);
end;

procedure TfrmOptionFinishSelectionsDEF.GetOptionsCabinets(
  const aOptionsCabinetID: integer);
begin
  datOptionsCabinets.Close;
  datOptionsCabinets.ParamByName('OptionsCabinetsID').AsInteger := aOptionsCabinetID;
  datOptionsCabinets.Open();

  if datOptionsCabinets.RecordCount > 0 then
  begin
    datFinishSelections1.Close;
    datFinishSelections1.ParamByName('OptionsCabinetsID').AsInteger := aOptionsCabinetID;
    datFinishSelections1.Open();

    datFinishSelections2.Close;
    datFinishSelections2.ParamByName('OptionsCabinetsID').AsInteger := aOptionsCabinetID;
    datFinishSelections2.Open();
  end;
end;

end.
