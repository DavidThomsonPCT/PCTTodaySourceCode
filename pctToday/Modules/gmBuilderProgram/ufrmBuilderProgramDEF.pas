unit ufrmBuilderProgramDEF;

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
  dxUIAClasses, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel,
  Vcl.ActnMan, Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls;

type
  TfrmBuilderProgramDEF = class(TForm)
    dsProgram: TDataSource;
    pnlBuilderProgram: TJvCaptionPanel;
    datProgram: TFDQuery;
    qryBuilders: TFDQuery;
    dsBuilders: TDataSource;
    cxLabel1: TcxLabel;
    cbBuilderID: TcxDBLookupComboBox;
    cxLabel2: TcxLabel;
    edtDescription: TcxDBTextEdit;
    qryAlreadyExists: TFDQuery;
    btnOptions: TButton;
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    acOptions: TAction;
    btnBuilderSubCategories: TButton;
    acSubCategories: TAction;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtInActiveDate: TcxDBDateEdit;
    edtInActiveBy: TcxDBTextEdit;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datProgramBeforePost(DataSet: TDataSet);
    procedure acOptionsExecute(Sender: TObject);
    procedure acSubCategoriesExecute(Sender: TObject);
    procedure datProgramAfterOpen(DataSet: TDataSet);
    procedure edtInActiveDatePropertiesCloseUp(Sender: TObject);
    procedure datProgramNewRecord(DataSet: TDataSet);
  private
    FProgramID, FBuilderID: integer;
    FUserID: String;
    function AlreadyExists(const aBuilderID: integer; aProgramName: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProgramID: integer read FProgramID write FProgramID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmBuilderProgramDEF: TfrmBuilderProgramDEF;

implementation

uses udmBuilderProgram, ufrmBuilderOptionsDEF, ufrmBuilderOptionSubCategories;

{$R *.dfm}

procedure TfrmBuilderProgramDEF.acCancelExecute(Sender: TObject);
begin
  datProgram.Cancel;
end;

procedure TfrmBuilderProgramDEF.acNewExecute(Sender: TObject);
begin
  if datProgram.State in [dsEdit, dsInsert] then datProgram.Post;
  datProgram.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmBuilderProgramDEF.acOptionsExecute(Sender: TObject);
var
  frmBuilderOptionsDEF : TfrmBuilderOptionsDEF;
begin
  frmBuilderOptionsDEF := TfrmBuilderOptionsDEF.Create(Self);
  try
    frmBuilderOptionsDEF.ProgramID := FProgramID;
    frmBuilderOptionsDEF.UserID := FUserID;
    frmBuilderOptionsDEF.ShowModal;
  finally
    frmBuilderOptionsDEF.Release;
  end;
end;

procedure TfrmBuilderProgramDEF.acSaveExecute(Sender: TObject);
begin
  if datProgram.State in [dsEdit, dsInsert] then datProgram.Post;
end;

procedure TfrmBuilderProgramDEF.acSubCategoriesExecute(Sender: TObject);
var
  frmBuilderOptionSubCategories : TfrmBuilderOptionSubCategories;
begin
  inherited;
  frmBuilderOptionSubCategories := TfrmBuilderOptionSubCategories.Create(Self);
  try
    frmBuilderOptionSubCategories.BuilderID := FBuilderID;
    frmBuilderOptionSubCategories.ShowModal;
  finally
    frmBuilderOptionSubCategories.Release;
  end;
end;

procedure TfrmBuilderProgramDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datProgram.Active and (datProgram.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
  acOptions.Enabled := acNew.Enabled;
  acSubCategories.Enabled := acNew.Enabled;
end;

function TfrmBuilderProgramDEF.AlreadyExists(const aBuilderID: integer;
  aProgramName: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('BuilderID').AsInteger := aBuilderID;
  qryAlreadyExists.ParamByName('ProgramName').AsString := aProgramName;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmBuilderProgramDEF.datProgramAfterOpen(DataSet: TDataSet);
begin
  FBuilderID := DataSet.FieldByName('BuilderID').AsInteger;
  FProgramID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmBuilderProgramDEF.datProgramBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('BuilderID').IsNull then
  begin
    MessageDlg('Please select a Builder.', mtError, [mbOK], 0);
    Abort;
  end;

end;

procedure TfrmBuilderProgramDEF.datProgramNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmBuilderProgramDEF.edtInActiveDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('InActiveBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('InActiveBy').AsString := FUserID;
  end;
end;

procedure TfrmBuilderProgramDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProgram.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datProgram.Post
    else
      datProgram.Cancel;
  end;
end;

procedure TfrmBuilderProgramDEF.FormShow(Sender: TObject);
begin
  qryBuilders.Close;
  qryBuilders.Open();

  datProgram.Close;
  datProgram.ParamByName('ProgramID').AsInteger := FProgramID;
  datProgram.Open;

  if FProgramID = 0 then datProgram.Insert;
end;

end.




