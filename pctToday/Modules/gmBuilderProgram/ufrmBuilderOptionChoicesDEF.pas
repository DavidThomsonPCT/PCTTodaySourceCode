unit ufrmBuilderOptionChoicesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxSpinEdit, cxDBEdit,
  cxTextEdit, Vcl.StdCtrls, cxCheckBox, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxMemo, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, Vcl.Grids,
  Vcl.DBGrids, dxBarBuiltInMenu, cxPC, Vcl.DBCtrls, cxLabel, cxDBLabel;

type
  TfrmBuilderOptionChoicesDEF = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    datBuilderProgram: TFDQuery;
    dsBuilderProgram: TDataSource;
    Label1: TLabel;
    edtBuilder: TcxDBTextEdit;
    Label2: TLabel;
    edtProgramName: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    edtGeneralCategory: TcxDBTextEdit;
    Label5: TLabel;
    edtMainCategory: TcxDBTextEdit;
    Label6: TLabel;
    edtSubCategory: TcxDBTextEdit;
    Label7: TLabel;
    edtOptionCode: TcxDBTextEdit;
    Label8: TLabel;
    qryBuilderSubCategories: TFDQuery;
    dsBuilderSubCategories: TDataSource;
    cbBuilderSubCategoryID: TcxDBLookupComboBox;
    Label9: TLabel;
    ckHasQty: TcxDBCheckBox;
    ckHasLocation: TcxDBCheckBox;
    mDescription: TcxDBMemo;
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    qryWoodFinish: TFDQuery;
    dsWoodFinish: TDataSource;
    qryDoorStyles: TFDQuery;
    dsDoorStyles: TDataSource;
    datBuilderFinishChoices1: TFDQuery;
    dsBuilderFinishChoices1: TDataSource;
    datBuilderFinishChoices1ID: TFDAutoIncField;
    datBuilderFinishChoices1WoodTypeID: TIntegerField;
    datBuilderFinishChoices1FinishID: TIntegerField;
    datBuilderFinishChoices1Description: TStringField;
    datBuilderFinishChoices2: TFDQuery;
    dsBuilderFinishChoices2: TDataSource;
    datBuilderFinishChoices2ID: TFDAutoIncField;
    datBuilderFinishChoices2DoorStyleID: TIntegerField;
    datBuilderFinishChoices2Description: TStringField;
    cxPageControl1: TcxPageControl;
    tsFinishes: TcxTabSheet;
    pnlWoodFinishDoorStyle: TJvCaptionPanel;
    Splitter1: TSplitter;
    grdWoodFinishes: TcxGrid;
    tvWoodFinishes: TcxGridDBTableView;
    tvWoodFinishesID: TcxGridDBColumn;
    tvWoodFinishesBuilderOptionsID: TcxGridDBColumn;
    tvWoodFinishesWoodTypeID: TcxGridDBColumn;
    tvWoodFinishesFinishID: TcxGridDBColumn;
    tvWoodFinishesDescription: TcxGridDBColumn;
    lvWoodFinishes: TcxGridLevel;
    grdDoorStyle: TcxGrid;
    tvDoorStyle: TcxGridDBTableView;
    tvDoorStyleID: TcxGridDBColumn;
    tvDoorStyleBuilderOptionsID: TcxGridDBColumn;
    tvDoorStyleDoorStyleID: TcxGridDBColumn;
    tvDoorStyleDescription: TcxGridDBColumn;
    lvDoorStyle: TcxGridLevel;
    tsHardware: TcxTabSheet;
    pnlHardwareStyleSizeFinish: TJvCaptionPanel;
    datBuilderHardwareChoices1: TFDQuery;
    datBuilderHardwareChoices2: TFDQuery;
    dsBuilderHardwareChoices1: TDataSource;
    dsBuilderHardwareChoices2: TDataSource;
    grdStyleSizeFinishes: TcxGrid;
    tvStyleSizeFinishes: TcxGridDBTableView;
    lvStyleSizeFinishes: TcxGridLevel;
    qryHardwareStyleSizes: TFDQuery;
    dsHardwareStyleSizes: TDataSource;
    qryHardwareFinishes: TFDQuery;
    dsHardwareFinishes: TDataSource;
    tvStyleSizeFinishesID: TcxGridDBColumn;
    tvStyleSizeFinishesBuilderOptionsID: TcxGridDBColumn;
    tvStyleSizeFinishesStyleID: TcxGridDBColumn;
    tvStyleSizeFinishesSizeID: TcxGridDBColumn;
    tvStyleSizeFinishesCenterID: TcxGridDBColumn;
    datBuilderHardwareChoices1ID: TFDAutoIncField;
    datBuilderHardwareChoices1StyleID: TIntegerField;
    datBuilderHardwareChoices1SizeID: TIntegerField;
    datBuilderHardwareChoices1CenterID: TIntegerField;
    datBuilderHardwareChoices1Description: TStringField;
    tvStyleSizeFinishesDescription: TcxGridDBColumn;
    Splitter2: TSplitter;
    grdFinishes: TcxGrid;
    tvFinishes: TcxGridDBTableView;
    lvFinishes: TcxGridLevel;
    tvFinishesID: TcxGridDBColumn;
    tvFinishesBuilderOptionsID: TcxGridDBColumn;
    tvFinishesFinishID: TcxGridDBColumn;
    datBuilderHardwareChoices2ID: TFDAutoIncField;
    datBuilderHardwareChoices2FinishID: TIntegerField;
    datBuilderHardwareChoices2Description: TStringField;
    tvFinishesDescription: TcxGridDBColumn;
    datBuilderFinishChoices1BuilderOptionsID: TIntegerField;
    datBuilderFinishChoices2BuilderOptionsID: TIntegerField;
    datBuilderHardwareChoices1BuilderOptionsID: TIntegerField;
    datBuilderHardwareChoices2BuilderOptionsID: TIntegerField;
    edtOptionID: TcxDBLookupComboBox;
    qryCompanyOptions: TFDQuery;
    dsCompanyOptions: TDataSource;
    qryGeneralCategories: TFDQuery;
    dsGeneralCategories: TDataSource;
    datBuilderProgramID: TFDAutoIncField;
    datBuilderProgramProgramID: TIntegerField;
    datBuilderProgramOptionID: TIntegerField;
    datBuilderProgramOptionCode: TStringField;
    datBuilderProgramDescription: TStringField;
    datBuilderProgramGeneralCategoryID: TIntegerField;
    datBuilderProgramMainCategoryID: TIntegerField;
    datBuilderProgramChoiceType: TStringField;
    datBuilderProgramSubCategoryID: TIntegerField;
    datBuilderProgramBuilderSubCategoryID: TIntegerField;
    datBuilderProgramLevelID: TIntegerField;
    datBuilderProgramHasQty: TBooleanField;
    datBuilderProgramHasLocation: TBooleanField;
    datBuilderProgramProgramName: TStringField;
    datBuilderProgramBuilderID: TIntegerField;
    datBuilderProgramBuilder: TWideStringField;
    datBuilderProgramCompanyOptionCode: TStringField;
    datBuilderProgramGeneralCategory: TStringField;
    qryMainCategories: TFDQuery;
    dsMainCategories: TDataSource;
    datBuilderProgramMainCategory: TStringField;
    qrySubCategories: TFDQuery;
    dsSubCategories: TDataSource;
    datBuilderProgramSubCategory: TStringField;
    ckHasPrice: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datBuilderFinishChoices1NewRecord(DataSet: TDataSet);
    procedure edtOptionIDPropertiesCloseUp(Sender: TObject);
  private
    FBuilderOptionsID: integer;
    { Private declarations }
  public
    { Public declarations }
    property BuilderOptionsID: integer read FBuilderOptionsID write FBuilderOptionsID;
  end;

var
  frmBuilderOptionChoicesDEF: TfrmBuilderOptionChoicesDEF;

implementation

{$R *.dfm}

uses udmBuilderProgram;

procedure TfrmBuilderOptionChoicesDEF.acCancelExecute(Sender: TObject);
begin
  datBuilderProgram.Cancel;
  datBuilderFinishChoices1.Cancel;
  datBuilderFinishChoices2.Cancel;
  datBuilderHardwareChoices1.Cancel;
  datBuilderHardwareChoices2.Cancel;

  datBuilderProgram.Close;
  datBuilderProgram.ParamByName('BuilderOptionsID').AsInteger := FBuilderOptionsID;
  datBuilderProgram.Open();
end;

procedure TfrmBuilderOptionChoicesDEF.acSaveExecute(Sender: TObject);
begin
  if datBuilderProgram.State in [dsEdit, dsinsert] then datBuilderProgram.Post;
  if datBuilderFinishChoices1.State in [dsEdit, dsinsert] then datBuilderFinishChoices1.Post;
  if datBuilderFinishChoices2.State in [dsEdit, dsinsert] then datBuilderFinishChoices2.Post;
  if datBuilderHardwareChoices1.State in [dsEdit, dsinsert] then datBuilderHardwareChoices1.Post;
  if datBuilderHardwareChoices2.State in [dsEdit, dsinsert] then datBuilderHardwareChoices2.Post;

  datBuilderProgram.Close;
  datBuilderProgram.ParamByName('BuilderOptionsID').AsInteger := FBuilderOptionsID;
  datBuilderProgram.Open();
end;

procedure TfrmBuilderOptionChoicesDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datBuilderProgram.Active and (datBuilderProgram.State in [dsEdit, dsInsert])) or
     (datBuilderFinishChoices1.Active and (datBuilderFinishChoices1.State in [dsEdit, dsInsert])) or
      (datBuilderFinishChoices2.Active and (datBuilderFinishChoices2.State in [dsEdit, dsInsert])) or
       (datBuilderHardwareChoices1.Active and (datBuilderHardwareChoices1.State in [dsEdit, dsInsert])) or
        (datBuilderHardwareChoices2.Active and (datBuilderHardwareChoices2.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmBuilderOptionChoicesDEF.datBuilderFinishChoices1NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('BuilderOptionsID').AsInteger := FBuilderOptionsID;
end;

procedure TfrmBuilderOptionChoicesDEF.edtOptionIDPropertiesCloseUp(
  Sender: TObject);
begin
  qryCompanyOptions.First;
  if qryCompanyOptions.Locate('ID',StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0),[]) then
  begin
    if not(datBuilderProgram.State in [dsEdit, dsInsert]) then datBuilderProgram.Edit;
    datBuilderProgram.FieldByName('GeneralCategoryID').AsInteger := qryCompanyOptions.FieldByName('GeneralCategoryID').AsInteger;
    datBuilderProgram.FieldByName('MainCategoryID').AsInteger := qryCompanyOptions.FieldByName('MainCategoryID').AsInteger;
    datBuilderProgram.FieldByName('SubCategoryID').AsInteger := qryCompanyOptions.FieldByName('SubCategoryID').AsInteger;
  end;
end;

procedure TfrmBuilderOptionChoicesDEF.FormShow(Sender: TObject);
begin
  qryCompanyOptions.Close;
  qryCompanyOptions.Open();

  datBuilderProgram.Close;
  datBuilderProgram.ParamByName('BuilderOptionsID').AsInteger := FBuilderOptionsID;
  datBuilderProgram.Open();

  tsFinishes.Visible := False;
  tsHardware.Visible := False;

  cxPageControl1.HideTabs := True;

  if datBuilderProgram.FieldByName('ChoiceType').AsString = 'Wood / Finish' then
  begin
    tsFinishes.Visible := True;
  end
  else
  if datBuilderProgram.FieldByName('ChoiceType').AsString = 'Hardware' then
  begin
    tsHardware.Visible := True;
  end
  else
    Self.Height := Self.Height - cxPageControl1.Height;

  qryGeneralCategories.Close;
  qryGeneralCategories.Open();

  qryMainCategories.Close;
  qryMainCategories.Open();

  qrySubCategories.Close;
  qrySubCategories.Open();

  qryBuilderSubCategories.Close;
  qryBuilderSubCategories.ParamByName('BuilderID').AsInteger := datBuilderProgram.FieldByName('BuilderID').AsInteger;
  qryBuilderSubCategories.Open();

  qryWoodFinish.Close;
  qryWoodFinish.ParamByName('BuilderID').AsInteger := datBuilderProgram.FieldByName('BuilderID').AsInteger;
  qryWoodFinish.Open();

  qryDoorStyles.Close;
  qryDoorStyles.ParamByName('BuilderID').AsInteger := datBuilderProgram.FieldByName('BuilderID').AsInteger;
  qryDoorStyles.Open();

  datBuilderFinishChoices1.Close;
  datBuilderFinishChoices1.ParamByName('BuilderOptionsID').AsInteger := FBuilderOptionsID;
  datBuilderFinishChoices1.Open();

  datBuilderFinishChoices2.Close;
  datBuilderFinishChoices2.ParamByName('BuilderOptionsID').AsInteger := FBuilderOptionsID;
  datBuilderFinishChoices2.Open();

  qryHardwareStyleSizes.Close;
  qryHardwareStyleSizes.Open();

  qryHardwareFinishes.Close;
  qryHardwareFinishes.Open();

  datBuilderHardwareChoices1.Close;
  datBuilderHardwareChoices1.ParamByName('BuilderOptionsID').AsInteger := FBuilderOptionsID;
  datBuilderHardwareChoices1.Open();

  datBuilderHardwareChoices2.Close;
  datBuilderHardwareChoices2.ParamByName('BuilderOptionsID').AsInteger := FBuilderOptionsID;
  datBuilderHardwareChoices2.Open();
end;

end.
