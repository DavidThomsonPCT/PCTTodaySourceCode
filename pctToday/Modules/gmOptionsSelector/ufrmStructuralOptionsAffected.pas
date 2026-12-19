unit ufrmStructuralOptionsAffected;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxLabel, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxDBLabel, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.Grids, Vcl.DBGrids, cxDBEdit,
  cxCurrencyEdit, Vcl.StdCtrls, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, System.UITypes, cxCheckBox;

type
  TfrmStructuralOptionsAffected = class(TForm)
    JvCaptionPanel2: TJvCaptionPanel;
    qryOptionsList: TFDQuery;
    dsOptionsList: TDataSource;
    datAffected: TFDQuery;
    dsAffected: TDataSource;
    tvAffected: TcxGridDBTableView;
    lvAffected: TcxGridLevel;
    grdAffected: TcxGrid;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnNewVersion: TToolButton;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    JvCaptionPanel3: TJvCaptionPanel;
    Label3: TLabel;
    edtBuilder: TcxDBTextEdit;
    Label4: TLabel;
    edtProjectName: TcxDBTextEdit;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    tvAffectedProjectID: TcxGridDBColumn;
    tvAffectedMainProjectOptionID: TcxGridDBColumn;
    tvAffectedAffectedProjectOptionID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure datAffectedNewRecord(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FProjectID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmStructuralOptionsAffected: TfrmStructuralOptionsAffected;

implementation

{$R *.dfm}

uses udmOptionsSelector;

procedure TfrmStructuralOptionsAffected.acCancelExecute(Sender: TObject);
begin
  datAffected.Cancel;
end;

procedure TfrmStructuralOptionsAffected.acSaveExecute(Sender: TObject);
begin
  if datAffected.State in [dsinsert,dsEdit] then datAffected.Post;
end;

procedure TfrmStructuralOptionsAffected.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datAffected.Active and (datAffected.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmStructuralOptionsAffected.datAffectedNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
end;

procedure TfrmStructuralOptionsAffected.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datAffected.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
        datAffected.Post
    else
    begin
      datAffected.Cancel;
    end;
  end;
end;

procedure TfrmStructuralOptionsAffected.FormShow(Sender: TObject);
begin
  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open();

  qryOptionsList.Close;
  qryOptionsList.ParamByName('ProjectID').AsInteger := FProjectID;
  qryOptionsList.Open();

  datAffected.Close;
  datAffected.ParamByName('ProjectID').AsInteger := FProjectID;
  datAffected.Open();
end;

end.
