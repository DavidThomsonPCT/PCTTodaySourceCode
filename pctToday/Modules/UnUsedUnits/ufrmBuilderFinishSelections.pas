unit ufrmBuilderFinishSelections;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxDropDownEdit,
  cxCalendar, cxCurrencyEdit, cxCheckBox, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxLabel, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  Vcl.StdCtrls;

type
  TfrmBuilderFinishSelections = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    Panel1: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    cxLabel1: TcxLabel;
    edtBuilderName: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edtOptionCode: TcxDBTextEdit;
    cbOptionsCategoryID: TcxDBLookupComboBox;
    cxLabel4: TcxLabel;
    cbHasQty: TcxDBCheckBox;
    cbHasLocation: TcxDBCheckBox;
    edtSortOrder: TcxDBCurrencyEdit;
    cxLabel10: TcxLabel;
    cxLabel8: TcxLabel;
    edtLoggedDate: TcxDBDateEdit;
    edtInActiveDate: TcxDBDateEdit;
    cxLabel9: TcxLabel;
    cxLabel5: TcxLabel;
    mDescription: TcxDBMemo;
    datOptionsCabinets: TFDQuery;
    dsOptionsCabinets: TDataSource;
    qryOptionsCategories: TFDQuery;
    dsOptionsCategories: TDataSource;
    qryWoodFinish: TFDQuery;
    dsWoodFinish: TDataSource;
    qryDoorStyle: TFDQuery;
    dsDoorStyle: TDataSource;
    datSelections1: TFDQuery;
    dsSelections1: TDataSource;
    datSelections2: TFDQuery;
    dsSelections2: TDataSource;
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
    btnAdd: TButton;
    acSelections: TAction;
    procedure FormShow(Sender: TObject);
    procedure datOptionsCabinetsNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure qryProjectInfoAfterOpen(DataSet: TDataSet);
    procedure acSelectionsExecute(Sender: TObject);
  private
    FUserID: String;
    FOptionsCabinetsID: Integer;
    FProjectID: integer;
    FBuilderID: integer;
    procedure GetFinishOptions();
    { Private declarations }
  public
    { Public declarations }
    property OptionsCabinetsID: integer read FOptionsCabinetsID write FOptionsCabinetsID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmBuilderFinishSelections: TfrmBuilderFinishSelections;

implementation

{$R *.dfm}

uses udmOptions;

procedure TfrmBuilderFinishSelections.acCancelExecute(Sender: TObject);
begin
  datOptionsCabinets.Cancel;
  datSelections1.Cancel;
  datSelections2.Cancel;

  GetOptionsCabinets(FOptionsCabinetsID);
end;

procedure TfrmBuilderFinishSelections.acSaveExecute(Sender: TObject);
begin
  if datOptionsCabinets.State in [dsEdit, dsinsert] then datOptionsCabinets.Post;
  if datSelections1.State in [dsEdit, dsinsert] then datSelections1.Post;
  if datSelections2.State in [dsEdit, dsinsert] then datSelections2.Post;

  GetOptionsCabinets(FOptionsCabinetsID);
end;

procedure TfrmBuilderFinishSelections.acSelectionsExecute(Sender: TObject);
begin
  if datSelections1.State in [dsEdit, dsinsert] then datSelections1.Post;
  if datSelections2.State in [dsEdit, dsinsert] then datSelections2.Post;
end;

procedure TfrmBuilderFinishSelections.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOptionsCabinets.Active and (datOptionsCabinets.State in [dsEdit, dsInsert])) or
     (datSelections1.Active and (datSelections1.State in [dsEdit, dsInsert])) or
      (datSelections2.Active and (datSelections2.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;

  acSelections.Enabled :=
     (datSelections1.Active and (datSelections1.State in [dsEdit, dsInsert])) or
      (datSelections2.Active and (datSelections2.State in [dsEdit, dsInsert]));
end;

procedure TfrmBuilderFinishSelections.datOptionsCabinetsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('OptionsCategoryID').AsInteger := 2;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmBuilderFinishSelections.FormShow(Sender: TObject);
begin
  qryOptionsCategories.Close;
  qryOptionsCategories.Open();

  cbOptionsCategoryID.ItemIndex := 0;

  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open();

  qryWoodFinish.Close;
  qryWoodFinish.ParamByName('BuilderID').AsInteger := FBuilderID;
  qryWoodFinish.Open();

  qryDoorStyle.Close;
  qryDoorStyle.ParamByName('BuilderID').AsInteger := FBuilderID;
  qryDoorStyle.Open();

  GetFinishOptions();
end;

procedure TfrmBuilderFinishSelections.GetFinishOptions();
begin
  datOptionsCabinets.Close;
  datOptionsCabinets.ParamByName('OptionsCabinetsID').AsInteger := FOptionsCabinetsID;
  datOptionsCabinets.Open();
end;

procedure TfrmBuilderFinishSelections.qryProjectInfoAfterOpen(
  DataSet: TDataSet);
begin
  FBuilderID := DataSet.FieldByName('BuilderID').AsInteger
end;

end.
