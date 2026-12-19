unit ufrmOptionRulesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, cxLabel, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxCurrencyEdit, cxDBLookupComboBox, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, System.UITypes, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, Vcl.Grids, Vcl.DBGrids;

type
  TfrmOptionRulesDEF = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    JvCaptionPanel4: TJvCaptionPanel;
    JvCaptionPanel5: TJvCaptionPanel;
    tvLinked: TcxGridDBTableView;
    lvLinked: TcxGridLevel;
    grdLinked: TcxGrid;
    grdIncChoices: TcxGrid;
    tvIncChoices: TcxGridDBTableView;
    lvIncChoices: TcxGridLevel;
    datLinked: TFDQuery;
    dsLinked: TDataSource;
    tvLinkedOptionsCabinetID: TcxGridDBColumn;
    tvLinkedMainOptionCode: TcxGridDBColumn;
    tvLinkedOptionCode: TcxGridDBColumn;
    qryLinkCodes1: TFDQuery;
    dsLinkCodes1: TDataSource;
    qryLinkCodes2: TFDQuery;
    dsLinkCodes2: TDataSource;
    qryLinkCodes3: TFDQuery;
    dsLinkCodes3: TDataSource;
    qryLinkCodes4: TFDQuery;
    dsLinkCodes4: TDataSource;
    datOptions: TFDQuery;
    dsOptions: TDataSource;
    datChoices: TFDQuery;
    dsChoices: TDataSource;
    qrySelections1: TFDQuery;
    dsSelections1: TDataSource;
    tvIncChoicesProjectID: TcxGridDBColumn;
    tvIncChoicesOptionCode: TcxGridDBColumn;
    tvIncChoicesSelection1: TcxGridDBColumn;
    tvIncChoicesSelection2: TcxGridDBColumn;
    grdInComp: TcxGrid;
    tvInComp: TcxGridDBTableView;
    tvInCompOptionsCabinetID: TcxGridDBColumn;
    tvInCompMainOptionCode: TcxGridDBColumn;
    tvInCompOptionCode: TcxGridDBColumn;
    lvInComp: TcxGridLevel;
    qrySelections2: TFDQuery;
    dsSelections2: TDataSource;
    qryOptionsList: TFDQuery;
    dsOptionsList: TDataSource;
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
    Shape1: TShape;
    cxLabel3: TcxLabel;
    Shape2: TShape;
    Shape3: TShape;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cbAddOptionCode: TcxLookupComboBox;
    qryAddOptionsList: TFDQuery;
    dsAddOptionsList: TDataSource;
    qryAddSelections1: TFDQuery;
    dsAddSelections1: TDataSource;
    qryAddSelections2: TFDQuery;
    dsAddSelections2: TDataSource;
    cbAddSelections1: TcxLookupComboBox;
    cbAddSelections2: TcxLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure datLinkedNewRecord(DataSet: TDataSet);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbAddSelections2PropertiesCloseUp(Sender: TObject);
  private
    FProjectID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmOptionRulesDEF: TfrmOptionRulesDEF;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments;

procedure TfrmOptionRulesDEF.acCancelExecute(Sender: TObject);
begin
  datLinked.Cancel;
  datOptions.Cancel;
  datChoices.Cancel;
end;

procedure TfrmOptionRulesDEF.acSaveExecute(Sender: TObject);
begin
  if datLinked.State in [dsEdit, dsinsert] then datLinked.Post;
  if datoptions.State in [dsEdit, dsinsert] then datoptions.Post;
  if datChoices.State in [dsEdit, dsinsert] then datChoices.Post;
end;

procedure TfrmOptionRulesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datLinked.Active and (datLinked.State in [dsEdit, dsInsert])) or
    (datOptions.Active and (datOptions.State in [dsEdit, dsInsert])) or
    (datChoices.Active and (datChoices.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmOptionRulesDEF.cbAddSelections2PropertiesCloseUp(Sender: TObject);
begin
  datChoices.Insert;
  datChoices.FieldByName('OptionCode').AsString := cbAddOptionCode.Text;
  datChoices.FieldByName('Selection1').AsString := cbAddSelections1.Text;
  datChoices.FieldByName('Selection2').AsString := cbAddSelections2.Text;
  datChoices.Post;
  cbAddOptionCode.Clear;
  cbAddSelections1.Clear;
  cbAddSelections2.Clear;
end;

procedure TfrmOptionRulesDEF.datLinkedNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
end;

procedure TfrmOptionRulesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datLinked.State in [dsEdit, dsinsert]) or
      (datOptions.State in [dsEdit, dsinsert]) or
       (datChoices.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      acSave.Execute
    else
      acCancel.Execute
  end;
end;

procedure TfrmOptionRulesDEF.FormShow(Sender: TObject);
begin
  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open();

  {$region 'Linked'}
  qryLinkCodes1.Close;
  qryLinkCodes1.ParamByName('ProjectID').AsInteger := FProjectID;
  qryLinkCodes1.Open();

  qryLinkCodes2.Close;
  qryLinkCodes2.ParamByName('ProjectID').AsInteger := FProjectID;
  qryLinkCodes2.Open();

  datLinked.Close;
  datLinked.ParamByName('ProjectID').AsInteger := ProjectID;
  datLinked.Open();
  {$endregion}

  {$region 'Incompatible Options'}
  qryLinkCodes3.Close;
  qryLinkCodes3.ParamByName('ProjectID').AsInteger := FProjectID;
  qryLinkCodes3.Open();

  qryLinkCodes4.Close;
  qryLinkCodes4.ParamByName('ProjectID').AsInteger := FProjectID;
  qryLinkCodes4.Open();

  datOptions.Close;
  datOptions.ParamByName('ProjectID').AsInteger := FProjectID;
  datOptions.Open();
  {$endregion}

  {$region 'Incompatible Choices'}
  qryOptionsList.Close;
  qryOptionsList.ParamByName('ProjectID').AsInteger := FProjectID;
  qryOptionsList.Open();

  qrySelections1.Close;
  qrySelections1.ParamByName('ProjectID').AsInteger := FProjectID;
  qrySelections1.Open();

  qrySelections2.Close;
  qrySelections2.ParamByName('ProjectID').AsInteger := FProjectID;
  qrySelections2.Open();

  datChoices.Close;
  datChoices.ParamByName('ProjectID').AsInteger := FProjectID;
  datChoices.Open();

  qryAddOptionsList.Close;
  qryAddOptionsList.ParamByName('ProjectID').AsInteger := FProjectID;
  qryAddOptionsList.Open();

  qryAddSelections1.Close;
  qryAddSelections1.Open();

  qryAddSelections2.Close;
  qryAddSelections2.Open();
  {$endregion}
end;

end.
