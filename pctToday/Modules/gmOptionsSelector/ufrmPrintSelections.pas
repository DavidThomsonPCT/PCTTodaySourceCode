unit ufrmPrintSelections;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, frxClass, frCoreClasses, frxDBSet,
  Data.DB, dxmdaset, Data.Win.ADODB, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPrintSelections = class(TForm)
    frxSelectionsSelected: TfrxReport;
    frxDBJobInfo: TfrxDBDataset;
    frxDBProductionData: TfrxDBDataset;
    Panel1: TPanel;
    qryJobInfo: TFDQuery;
    qryProductionData: TFDQuery;
    qrySelected: TFDQuery;
    frxDBSelected: TfrxDBDataset;
    qryBuyerInfo: TFDQuery;
    frxDBBuyerInfo: TfrxDBDataset;
    qryDesignerInfo: TFDQuery;
    frxDBDesignerInfo: TfrxDBDataset;
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    FSelectedOnly: boolean;
    FVersionID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property VersionID: integer read FVersionID write FVersionID;
  end;

var
  frmPrintSelections: TfrmPrintSelections;

implementation

{$R *.dfm}

uses udmOptionsSelector;

procedure TfrmPrintSelections.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.ParamByName('VersionID').AsInteger := FVersionID;
  qryJobInfo.Open;

  qryDesignerInfo.Close;
  qryDesignerInfo.ParamByName('Designer').AsString := qryJobInfo.FieldByName('Designer').AsString;
  qryDesignerInfo.Open;

  qryProductionData.Close;
  qryProductionData.ParamByName('JobID').AsInteger := FJobID;
  qryProductionData.Open;

  qrySelected.Close;
  qrySelected.ParamByName('JobID').AsInteger := FJobID;
  qrySelected.ParamByName('VersionID').AsInteger := FVersionID;
  qrySelected.Open;

  if frxSelectionsSelected.PrepareReport then frxSelectionsSelected.ShowPreparedReport;

  qrySelected.Close;

  PostMessage(Handle, WM_CLOSE, 0, 0);
end;

end.
