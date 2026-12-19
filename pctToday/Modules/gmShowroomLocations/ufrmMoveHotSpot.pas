unit ufrmMoveHotSpot;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, StdCtrls, ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxSpinEdit, Vcl.DBCtrls, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TNotifyEvent = procedure(Sender: TObject) of object;

type
  TfrmMoveHotSpot = class(TForm)
    pnlFooter: TPanel;
    pnlBody: TPanel;
    dsHotspot: TDataSource;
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
    Label6: TLabel;
    stHeight: TDBText;
    Label7: TLabel;
    seHeight: TcxSpinEdit;
    Label8: TLabel;
    stWidth: TDBText;
    Label9: TLabel;
    seWidth: TcxSpinEdit;
    procedure FormShow(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
  private
    { Private declarations }
    FHotspotID: Integer;
    FChanged: Boolean;
    FOnNotify: TNotifyEvent;
    procedure SaveChanges;
  public
    { Public declarations }
//    constructor Create(aOwner: TComponent; aHotspotID: Integer); overload;
    property HotSpotID: integer read FHotSpotID write FHotSpotID;
    property OnNotify: TNotifyEvent read FOnNotify write FOnNotify;
  published
    property Changed: Boolean read FChanged;
  end;

var
  frmMoveHotSpot: TfrmMoveHotSpot;

implementation

uses udmShowroomLocations;

{$R *.dfm}

{ TMoveHotSpotForm }

procedure TfrmMoveHotSpot.btnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmMoveHotSpot.btnOkClick(Sender: TObject);
begin
  SaveChanges;
  if Assigned(FOnNotify) then FOnNotify(Self);
end;

//constructor TfrmMoveHotSpot.Create(aOwner: TComponent; aHotspotID: Integer);
//begin
//  inherited Create(aOwner);
//  FHotspotID := aHotspotID;
//  FChanged := false;
//end;

procedure TfrmMoveHotSpot.FormShow(Sender: TObject);
begin
  datHotSpot.Close;
  datHotSpot.ParamByName('HotSpotID').AsInteger := FHotspotID;
  datHotSpot.Open;

  seXPos.Value := datHotSpot.FieldByName('X').AsInteger;
  seYPos.Value := datHotSpot.FieldByName('Y').AsInteger;
  seHeight.Value := datHotSpot.FieldByName('Height').AsInteger;
  seWidth.Value := datHotSpot.FieldByName('Width').AsInteger;
end;

procedure TfrmMoveHotSpot.SaveChanges;
begin
  cmdWork.CommandText.Add(
    'UPDATE ShowroomHotSpot' +
    ' SET X = ' + IntToStr(seXPos.Value) + ', ' +
    '   Y = ' + IntToStr(seYPos.Value) + ', ' +
    '   Height = ' + IntToStr(seHeight.Value) + ', ' +
    '   Width = ' + IntToStr(seWidth.Value) +
    ' WHERE HotSpotID = ' + IntToStr(FHotspotID));
  cmdWork.Execute;

  FChanged := true;
end;

end.
