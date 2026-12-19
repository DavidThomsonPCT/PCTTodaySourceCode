unit ufrmWoodDoorStyles;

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
  TfrmWoodDoorStyles = class(TForm)
    tvWoodDoorStyles: TcxGridDBTableView;
    lvWoodDoorStyles: TcxGridLevel;
    grdWoodDoorStyles: TcxGrid;
    qryWoodFinish: TFDQuery;
    dsWoodFinish: TDataSource;
    pnlTop: TPanel;
    tbPCT: TToolBar;
    btnCreateMultiple: TButton;
    tvWoodDoorStylesWoodTypeID: TcxGridDBColumn;
    tvWoodDoorStylesFinishID: TcxGridDBColumn;
    tvWoodDoorStylesWoodType: TcxGridDBColumn;
    tvWoodDoorStylesFinish: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCreateMultipleClick(Sender: TObject);
    procedure tvWoodDoorStylesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWoodDoorStylesDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWoodDoorStyles: TfrmWoodDoorStyles;

implementation

{$R *.dfm}

uses udmOptionChoices, ufrmWoodDoorStylesDEF;

procedure TfrmWoodDoorStyles.btnCreateMultipleClick(Sender: TObject);
var
  frmWoodDoorStylesDEF: TfrmWoodDoorStylesDEF;
begin
  frmWoodDoorStylesDEF := TfrmWoodDoorStylesDEF.Create(Self);
  try
    frmWoodDoorStylesDEF.ShowModal;
  finally
    frmWoodDoorStylesDEF.Release;
  end;
  qryWoodFinish.Close;
  qryWoodFinish.Open();
end;

procedure TfrmWoodDoorStyles.FormShow(Sender: TObject);
begin
  qryWoodFinish.Close;
  qryWoodFinish.Open();
end;

procedure TfrmWoodDoorStyles.tvWoodDoorStylesDblClick(Sender: TObject);
var
  frmWoodDoorStylesDEF: TfrmWoodDoorStylesDEF;
  iRecordID, iID : Integer;
begin
  if tvWoodDoorStyles.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  iRecordID := tvWoodDoorStyles.Controller.SelectedRecords[0].RecordIndex;
  iID := StrToIntDef(VarToStr(tvWoodDoorStyles.DataController.GetValue(iRecordID, tvWoodDoorStylesWoodTypeID.Index)),0);
  
  frmWoodDoorStylesDEF := TfrmWoodDoorStylesDEF.Create(self);
  try
    frmWoodDoorStylesDEF.WoodTypeID := iID;
    frmWoodDoorStylesDEF.ShowModal;
  finally
    frmWoodDoorStylesDEF.Release;
  end;

  qryWoodFinish.Close;
  qryWoodFinish.Open();
  Screen.Cursor := crDefault;  
end;

procedure TfrmWoodDoorStyles.tvWoodDoorStylesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
