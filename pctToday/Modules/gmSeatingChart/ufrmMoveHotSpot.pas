unit ufrmMoveHotSpot;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, StdCtrls, ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxSpinEdit, Vcl.DBCtrls, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TfrmMoveHotSpot = class(TForm)
    pnlHeader: TPanel;
    pnlFooter: TPanel;
    pnlBody: TPanel;
    dsHotspot: TDataSource;
    Label1: TLabel;
    dtDBStaticText1: TDBText;
    btnCancel: TButton;
    btnOk: TButton;
    Label2: TLabel;
    Label3: TLabel;
    stXPos: TDBText;
    stYPos: TDBText;
    Label4: TLabel;
    Label5: TLabel;
    seXPos: TcxSpinEdit;
    seYPos: TcxSpinEdit;
    datHotspot: TFDQuery;
    cmdWork: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
  private
    { Private declarations }
    FHotspotID: Integer;
    FChanged: Boolean;

    procedure SaveChanges;
  public
    { Public declarations }
    constructor Create(aOwner: TComponent; aHotspotID: Integer); overload;
  published
    property Changed: Boolean read FChanged;
  end;

var
  frmMoveHotSpot: TfrmMoveHotSpot;

implementation

uses udmSeatingChart;

{$R *.dfm}

{ TMoveHotSpotForm }

procedure TfrmMoveHotSpot.btnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmMoveHotSpot.btnOkClick(Sender: TObject);
begin
  SaveChanges;
  Close;
end;

constructor TfrmMoveHotSpot.Create(aOwner: TComponent; aHotspotID: Integer);
begin
  inherited Create(aOwner);
  FHotspotID := aHotspotID;
  FChanged := false;
end;

procedure TfrmMoveHotSpot.FormShow(Sender: TObject);
begin
  datHotSpot.Close;
  datHotSpot.ParamByName('HotSpotID').AsInteger := FHotspotID;
  datHotSpot.Open;

  seXPos.Value := datHotSpot.FieldByName('X').AsInteger;
  seYPos.Value := datHotSpot.FieldByName('Y').AsInteger;
end;

procedure TfrmMoveHotSpot.SaveChanges;
begin
  if (seXPos.Value <> datHotSpot.FieldByName('X').AsInteger) or
     (seYPos.Value <> datHotSpot.FieldByName('Y').AsInteger) then
  begin
    cmdWork.CommandText.Add(
      'UPDATE HotSpot' +
      ' SET X = ' + IntToStr(seXPos.Value) + ', ' +
      ' Y = ' + IntToStr(seYPos.Value) +
      ' WHERE HotSpotID = ' + IntToStr(FHotspotID));
    cmdWork.Execute;

    FChanged := true;
  end;
end;

end.
