unit ufrmCompanyOptionsDEF;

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
  dxUIAClasses, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TfrmCompanyOptionsDEF = class(TForm)
    dsOption: TDataSource;
    pnlCompanyOptions: TJvCaptionPanel;
    datOption: TFDQuery;
    Label2: TLabel;
    edtOptionCode: TcxDBTextEdit;
    Label3: TLabel;
    edtDescription: TcxDBTextEdit;
    Label4: TLabel;
    Label6: TLabel;
    cbGeneralCategoryID: TcxDBLookupComboBox;
    cbMainCategoryID: TcxDBLookupComboBox;
    cbSubCategoriesID: TcxDBLookupComboBox;
    Label7: TLabel;
    qryGeneral: TFDQuery;
    dsGeneral: TDataSource;
    qryMain: TFDQuery;
    dsMain: TDataSource;
    qrySub: TFDQuery;
    dsSub: TDataSource;
    Label1: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    edtInactiveDate: TcxDBDateEdit;
    edtLoggedBy: TcxDBTextEdit;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    Label9: TLabel;
    mPurpose: TcxDBMemo;
    btnGold: TAction;
    qryAllowOptionsCategories: TFDQuery;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datOptionNewRecord(DataSet: TDataSet);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure btnGoldExecute(Sender: TObject);
  private
    FOptionID: integer;
    FUserID: String;
    FAdmin:Boolean;
    function AllowOptionsCategories(const aUserID: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property OptionID: integer read FOptionID write FOptionID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCompanyOptionsDEF: TfrmCompanyOptionsDEF;

implementation

uses udmCompanyOptions;

{$R *.dfm}

procedure TfrmCompanyOptionsDEF.acCancelExecute(Sender: TObject);
begin
  datOption.Cancel;
end;

procedure TfrmCompanyOptionsDEF.acNewExecute(Sender: TObject);
begin
  if datOption.State in [dsEdit, dsInsert] then datOption.Post;
  datOption.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmCompanyOptionsDEF.acSaveExecute(Sender: TObject);
begin
  if datOption.State in [dsEdit, dsInsert] then datOption.Post;
end;

procedure TfrmCompanyOptionsDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datOption.Active and (datOption.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled) and FAdmin;
end;

function TfrmCompanyOptionsDEF.AllowOptionsCategories(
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

procedure TfrmCompanyOptionsDEF.btnGoldExecute(Sender: TObject);
begin
  if FAdmin then
    FAdmin := False
  else
    FAdmin := True;

  edtOptionCode.Enabled := FAdmin;
  cbGeneralCategoryID.Enabled := FAdmin;
  cbMainCategoryID.Enabled := FAdmin;
  cbSubCategoriesID.Enabled := FAdmin;
  edtDescription.Enabled := FAdmin;
  mPurpose.Enabled := FAdmin;
  edtInactiveDate.Enabled := FAdmin;
end;

procedure TfrmCompanyOptionsDEF.datOptionNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmCompanyOptionsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datOption.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datOption.Post
    else
      datOption.Cancel;
  end;
end;

procedure TfrmCompanyOptionsDEF.FormShow(Sender: TObject);
begin
  FAdmin := False;
  edtOptionCode.Enabled := False;
  cbGeneralCategoryID.Enabled := False;
  cbMainCategoryID.Enabled := False;
  cbSubCategoriesID.Enabled := False;
  edtDescription.Enabled := False;
  mPurpose.Enabled := False;
  edtInactiveDate.Enabled := False;

  btnGold.Enabled := AllowOptionsCategories(FUserID);

  qryGeneral.Close;
  qryGeneral.Open();

  qryMain.Close;
  qryMain.Open();

  qrySub.Close;
  qrySub.Open();

  datOption.Close;
  datOption.ParamByName('OptionID').AsInteger := FOptionID;
  datOption.Open;

//  if FOptionID = 0 then datOption.Insert;
end;

end.




