unit ufrmProjectOptionChoicesDEF;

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
  Vcl.DBGrids, dxBarBuiltInMenu, cxPC, cxCalendar, Vcl.Menus, cxHyperLinkEdit;

type
  TfrmProjectOptionChoicesDEF = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    datProjectOption: TFDQuery;
    dsProjectOption: TDataSource;
    Label1: TLabel;
    edtBuilder: TcxDBTextEdit;
    Label2: TLabel;
    edtProgramName: TcxDBTextEdit;
    Label3: TLabel;
    edtCompanyOptionCode: TcxDBTextEdit;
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
    datProjectFinishChoices1: TFDQuery;
    dsProjectFinishChoices1: TDataSource;
    datProjectFinishChoices1ID: TFDAutoIncField;
    datProjectFinishChoices1WoodTypeID: TIntegerField;
    datProjectFinishChoices1FinishID: TIntegerField;
    datProjectFinishChoices1Description: TStringField;
    datProjectFinishChoices2: TFDQuery;
    dsProjectFinishChoices2: TDataSource;
    datProjectFinishChoices2ID: TFDAutoIncField;
    datProjectFinishChoices2DoorStyleID: TIntegerField;
    datProjectFinishChoices2Description: TStringField;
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
    datProjectHardwareChoices1: TFDQuery;
    datProjectHardwareChoices2: TFDQuery;
    dsProjectHardwareChoices1: TDataSource;
    dsProjectHardwareChoices2: TDataSource;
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
    datProjectHardwareChoices1ID: TFDAutoIncField;
    datProjectHardwareChoices1StyleID: TIntegerField;
    datProjectHardwareChoices1SizeID: TIntegerField;
    datProjectHardwareChoices1CenterID: TIntegerField;
    datProjectHardwareChoices1Description: TStringField;
    tvStyleSizeFinishesDescription: TcxGridDBColumn;
    Splitter2: TSplitter;
    grdFinishes: TcxGrid;
    tvFinishes: TcxGridDBTableView;
    lvFinishes: TcxGridLevel;
    tvFinishesID: TcxGridDBColumn;
    tvFinishesBuilderOptionsID: TcxGridDBColumn;
    tvFinishesFinishID: TcxGridDBColumn;
    datProjectHardwareChoices2ID: TFDAutoIncField;
    datProjectHardwareChoices2FinishID: TIntegerField;
    datProjectHardwareChoices2Description: TStringField;
    tvFinishesDescription: TcxGridDBColumn;
    Label10: TLabel;
    edtBuilderOptionCode: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    edtLoggedBy: TcxDBTextEdit;
    Label11: TLabel;
    Label12: TLabel;
    ckDisabled: TcxDBCheckBox;
    Label14: TLabel;
    edtSortOrder: TcxDBCurrencyEdit;
    datProjectFinishChoices1ProjectID: TIntegerField;
    datProjectFinishChoices1ProjectOptionsID: TIntegerField;
    datProjectFinishChoices2ProjectID: TIntegerField;
    datProjectFinishChoices2ProjectOptionsID: TIntegerField;
    datProjectHardwareChoices1ProjectID: TIntegerField;
    datProjectHardwareChoices1ProjectOptionsID: TIntegerField;
    datProjectHardwareChoices2ProjectID: TIntegerField;
    datProjectHardwareChoices2ProjectOptionsID: TIntegerField;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    PricingUOM1: TMenuItem;
    edtInActiveDate: TcxDBDateEdit;
    Label13: TLabel;
    gbPricing: TGroupBox;
    qryUOM: TFDQuery;
    dsUOM: TDataSource;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    edtPrice: TcxDBCurrencyEdit;
    cbUOM: TcxDBLookupComboBox;
    mPricingDescription: TcxDBMemo;
    Label18: TLabel;
    mProcessingNotes: TcxDBMemo;
    Label19: TLabel;
    edtSpecSheet: TcxDBHyperLinkEdit;
    Label20: TLabel;
    cbProjectRoomID: TcxDBLookupComboBox;
    qryProjectRooms: TFDQuery;
    dsProjectRooms: TDataSource;
    ckHasPrice: TcxDBCheckBox;
    mOptionFeatures: TcxDBMemo;
    Label21: TLabel;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datProjectFinishChoices1NewRecord(DataSet: TDataSet);
    procedure PricingUOM1Click(Sender: TObject);
  private
    FProjectOptionsID: integer;
    FProjectID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property ProjectOptionsID: integer read FProjectOptionsID write FProjectOptionsID;
  end;

var
  frmProjectOptionChoicesDEF: TfrmProjectOptionChoicesDEF;

implementation

{$R *.dfm}

uses udmBuilderProgram, ufrmPricingUOMDEF;

procedure TfrmProjectOptionChoicesDEF.acCancelExecute(Sender: TObject);
begin
  datProjectOption.Cancel;
  datProjectFinishChoices1.Cancel;
  datProjectFinishChoices2.Cancel;
  datProjectHardwareChoices1.Cancel;
  datProjectHardwareChoices2.Cancel;
end;

procedure TfrmProjectOptionChoicesDEF.acSaveExecute(Sender: TObject);
begin
  if datProjectOption.State in [dsEdit, dsinsert] then datProjectOption.Post;
  if datProjectFinishChoices1.State in [dsEdit, dsinsert] then datProjectFinishChoices1.Post;
  if datProjectFinishChoices2.State in [dsEdit, dsinsert] then datProjectFinishChoices2.Post;
  if datProjectHardwareChoices1.State in [dsEdit, dsinsert] then datProjectHardwareChoices1.Post;
  if datProjectHardwareChoices2.State in [dsEdit, dsinsert] then datProjectHardwareChoices2.Post;
end;

procedure TfrmProjectOptionChoicesDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProjectOption.Active and (datProjectOption.State in [dsEdit, dsInsert])) or
     (datProjectFinishChoices1.Active and (datProjectFinishChoices1.State in [dsEdit, dsInsert])) or
      (datProjectFinishChoices2.Active and (datProjectFinishChoices2.State in [dsEdit, dsInsert])) or
       (datProjectHardwareChoices1.Active and (datProjectHardwareChoices1.State in [dsEdit, dsInsert])) or
        (datProjectHardwareChoices2.Active and (datProjectHardwareChoices2.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectOptionChoicesDEF.datProjectFinishChoices1NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectOptionsID').AsInteger := FProjectOptionsID;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
end;

procedure TfrmProjectOptionChoicesDEF.FormShow(Sender: TObject);
begin
  datProjectOption.Close;
  datProjectOption.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectOption.ParamByName('ProjectOptionsID').AsInteger := FProjectOptionsID;
  datProjectOption.Open();

  tsFinishes.Visible := False;
  tsHardware.Visible := False;

  cxPageControl1.HideTabs := True;

  if datProjectOption.FieldByName('ChoiceType').AsString = 'Wood / Finish' then
  begin
    tsFinishes.Visible := True;
  end
  else
  if datProjectOption.FieldByName('ChoiceType').AsString = 'Hardware' then
  begin
    tsHardware.Visible := True;
  end
  else
    Self.Height := Self.Height - cxPageControl1.Height;

  qryBuilderSubCategories.Close;
  qryBuilderSubCategories.ParamByName('BuilderID').AsInteger := datProjectOption.FieldByName('BuilderID').AsInteger;
  qryBuilderSubCategories.Open();

  qryWoodFinish.Close;
  qryWoodFinish.ParamByName('BuilderID').AsInteger := datProjectOption.FieldByName('BuilderID').AsInteger;
  qryWoodFinish.Open();

  qryDoorStyles.Close;
  qryDoorStyles.ParamByName('BuilderID').AsInteger := datProjectOption.FieldByName('BuilderID').AsInteger;
  qryDoorStyles.Open();

  datProjectFinishChoices1.Close;
  datProjectFinishChoices1.ParamByName('ProjectOptionsID').AsInteger := FProjectOptionsID;
  datProjectFinishChoices1.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectFinishChoices1.Open();

  datProjectFinishChoices2.Close;
  datProjectFinishChoices2.ParamByName('ProjectOptionsID').AsInteger := FProjectOptionsID;
  datProjectFinishChoices2.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectFinishChoices2.Open();

  qryHardwareStyleSizes.Close;
  qryHardwareStyleSizes.Open();

  qryHardwareFinishes.Close;
  qryHardwareFinishes.Open();

  qryUOM.Close;
  qryUOM.Open();

  qryProjectRooms.Close;
  qryProjectRooms.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectRooms.Open();

  datProjectHardwareChoices1.Close;
  datProjectHardwareChoices1.ParamByName('ProjectOptionsID').AsInteger := FProjectOptionsID;
  datProjectHardwareChoices1.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectHardwareChoices1.Open();

  datProjectHardwareChoices2.Close;
  datProjectHardwareChoices2.ParamByName('ProjectOptionsID').AsInteger := FProjectOptionsID;
  datProjectHardwareChoices2.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectHardwareChoices2.Open();
end;

procedure TfrmProjectOptionChoicesDEF.PricingUOM1Click(Sender: TObject);
var
  frmPricingUOMDEF: TfrmPricingUOMDEF;
begin
  frmPricingUOMDEF := TfrmPricingUOMDEF.Create(Self);
  try
    frmPricingUOMDEF.ShowModal;
  finally
    frmPricingUOMDEF.Release;
    qryUOM.Close;
    qryUOM.Open();
  end;
end;

end.
