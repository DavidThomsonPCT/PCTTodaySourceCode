unit ufrmWoodFinishes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.ExtCtrls, cxCurrencyEdit, cxTextEdit, Vcl.StdCtrls;

type
  TfrmWoodFinishes = class(TForm)
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    tvWoodFinishes: TcxGridDBTableView;
    lvWoodFinishes: TcxGridLevel;
    grdWoodFinishes: TcxGrid;
    qryWoodFinish: TFDQuery;
    dsWoodFinish: TDataSource;
    pnlTop: TPanel;
    tbPCT: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    btnCreateMultiple: TButton;
    tvWoodFinishesWoodTypeID: TcxGridDBColumn;
    tvWoodFinishesFinishID: TcxGridDBColumn;
    tvWoodFinishesWoodType: TcxGridDBColumn;
    tvWoodFinishesFinish: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCreateMultipleClick(Sender: TObject);
    procedure tvWoodFinishesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWoodFinishesDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWoodFinishes: TfrmWoodFinishes;

implementation

{$R *.dfm}

uses udmOptionChoices, ufrmWoodFinishesDEF;

procedure TfrmWoodFinishes.btnCreateMultipleClick(Sender: TObject);
var
  frmWoodFinishesDEF: TfrmWoodFinishesDEF;
begin
  frmWoodFinishesDEF := TfrmWoodFinishesDEF.Create(Self);
  try
    frmWoodFinishesDEF.ShowModal;
  finally
    frmWoodFinishesDEF.Release;
  end;
  qryWoodFinish.Close;
  qryWoodFinish.Open();
end;

procedure TfrmWoodFinishes.FormShow(Sender: TObject);
begin
  qryWoodFinish.Close;
  qryWoodFinish.Open();
end;

procedure TfrmWoodFinishes.tvWoodFinishesDblClick(Sender: TObject);
var
  frmWoodFinishesDEF: TfrmWoodFinishesDEF;
  iRecordID, iID : Integer;
begin
  if tvWoodFinishes.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  iRecordID := tvWoodFinishes.Controller.SelectedRecords[0].RecordIndex;
  iID := StrToIntDef(VarToStr(tvWoodFinishes.DataController.GetValue(iRecordID, tvWoodFinishesWoodTypeID.Index)),0);
  
  frmWoodFinishesDEF := TfrmWoodFinishesDEF.Create(self);
  try
    frmWoodFinishesDEF.WoodTypeID := iID;
    frmWoodFinishesDEF.ShowModal;
  finally
    frmWoodFinishesDEF.Release;
  end;

  qryWoodFinish.Close;
  qryWoodFinish.Open();
  Screen.Cursor := crDefault;  

end;

procedure TfrmWoodFinishes.tvWoodFinishesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
