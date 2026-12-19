unit uHSMaintenance;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, HotSpotImage, StdCtrls, ExtCtrls, DB,
  Grids, DBGrids, ComCtrls, ADODB, DBCtrls, System.UITypes,
  JvDBImage, dxmdaset, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxCurrencyEdit,
  dxUIAClasses;

type
  TfrmMaintenance = class(TForm)
    Panel3: TPanel;
    btnClose: TButton;
    btnLoad: TButton;
    kbm: TdxMemData;
    DataSource1: TDataSource;
    btnUpdate: TButton;
    btnSave: TButton;
    SaveDialog1: TSaveDialog;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    ScrollBox1: TScrollBox;
    HSIF1: THotSpotImage;
    ScrollBox2: TScrollBox;
    HSIF2: THotSpotImage;
    btnSaveToSql: TButton;
    ADOConnection1: TADOConnection;
    datHotSpot: TADODataSet;
    ADOCommand: TADOCommand;
    btnSavePlan: TButton;
    kbmHSIndex: TIntegerField;
    kbmHSID: TIntegerField;
    kbmHSX: TIntegerField;
    kbmHSY: TIntegerField;
    kbmHSName: TStringField;
    kbmPlanID: TIntegerField;
    btnUpdateHotSpot: TButton;
    updHotSpot: TADOCommand;
    sdHotspots: TSaveDialog;
    Panel5: TPanel;
    Panel4: TPanel;
    DBGrid1: TDBGrid;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    lbX: TLabel;
    lbY: TLabel;
    lbHeight: TLabel;
    lbwidth: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    lbID: TLabel;
    lbName: TLabel;
    Label5: TLabel;
    lbCount: TLabel;
    Panel6: TPanel;
    Button1: TButton;
    Label6: TLabel;
    edtHeight: TcxCurrencyEdit;
    Label10: TLabel;
    edtWidth: TcxCurrencyEdit;
    imgPlan: TJvDBImage;
    img: TImage;
    TabSheet3: TTabSheet;
    ScrollBox3: TScrollBox;
    HSIF3: THotSpotImage;
    procedure btnCloseClick(Sender: TObject);
    procedure HSIF1HotSpotEnter(Sender: TObject; HotSpot: THotSpot);
    procedure btnLoadClick(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
    procedure HSIF1HotSpotExit(Sender: TObject; HotSpot: THotSpot);
    procedure FormActivate(Sender: TObject);
    procedure btnSaveToSqlClick(Sender: TObject);
    procedure btnUpdateHotSpotClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    procedure LoadTable(const aHSI: THotSpotImage);
    procedure LoadSql(const aPlanID: Integer; const aHSI: THotSpotImage);
    procedure UpdateHotSpot(const aPlanID: integer; const aHSI: THotspotImage);
  public
    { Public declarations }
  end;

var
  frmMaintenance: TfrmMaintenance;

implementation

{$R *.dfm}

procedure TfrmMaintenance.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmMaintenance.HSIF1HotSpotEnter(Sender: TObject; HotSpot: THotSpot);
begin
  lbX.Caption := IntToStr(HotSpot.X);
  lbY.Caption := IntToStr(HotSpot.Y);
  lbHeight.Caption := IntToStr(HotSpot.Height);
  lbWidth.Caption := IntToStr(HotSpot.Width);
  lbID.Caption := IntToStr(HotSpot.ID);
  lbName.Caption := HotSpot.Name;
  Label7.Caption := IntToStr(HSIF1.HoveredItem);
end;

procedure TfrmMaintenance.HSIF1HotSpotExit(Sender: TObject; HotSpot: THotSpot);
begin
  lbX.Caption := '';
  lbY.Caption := '';
  lbHeight.Caption := '';
  lbWidth.Caption := '';
  lbID.Caption := '';
  lbName.Caption := '';
  Label7.Caption := '';
end;

procedure TfrmMaintenance.LoadTable(const aHSI: THotSpotImage);
var
  i: Integer;
begin
  kbm.Close;
  for i := 0 to aHSI.HotSpots.Count - 1 do
  begin
    if not kbm.Active then kbm.Open;
    kbm.Insert;
    kbm.FieldByName('HSIndex').AsInteger := aHSI.HotSpots[i].Index;
    kbm.FieldByName('HSID').AsInteger := aHSI.HotSpots[i].ID;
    kbm.FieldByName('HSX').AsInteger := aHSI.HotSpots[i].X;
    kbm.FieldByName('HSY').AsInteger := aHSI.HotSpots[i].Y;
    kbm.FieldByName('HSName').AsString := aHSI.HotSpots[i].Name;
    kbm.FieldByName('PlanID').AsInteger := PageControl1.ActivePageIndex;
    kbm.Post;
    aHSI.Picture.Bitmap.Canvas.Draw(aHSI.HotSpots[i].X,aHSI.HotSpots[i].Y,img.Picture.Graphic);
    aHSI.Picture.Bitmap.Canvas.TextOut( aHSI.HotSpots[i].X,aHSI.HotSpots[i].Y,aHSI.HotSpots[i].Name);
  end;
  if kbm.Active then
    lbCount.Caption := IntToStr(kbm.RecordCount)
  else
    lbCount.Caption := '0';

  aHSI.Invalidate;
end;

procedure TfrmMaintenance.btnLoadClick(Sender: TObject);
begin
  case PageControl1.ActivePageIndex of
    0: LoadTable(HSIF1);
    1: LoadTable(HSIF2);
    2: LoadTable(HSIF3);
  end;
end;

procedure TfrmMaintenance.btnUpdateClick(Sender: TObject);
var
  i: integer;
begin
  kbm.Open;
  if kbm.State in [dsEdit, dsInsert] then kbm.Post;
  begin
    kbm.First;
    while not kbm.Eof do
    begin
      i := kbm.FieldByName('HSIndex').AsInteger;
      HSIF1.HotSpots[i].ID := kbm.FieldByName('HSID').AsInteger;
      HSIF1.HotSpots[i].X := kbm.FieldByName('HSX').AsInteger;
      HSIF1.HotSpots[i].Y := kbm.FieldByName('HSY').AsInteger;
      HSIF1.HotSpots[i].Name := kbm.FieldByName('HSName').AsString;
      kbm.Next
    end;
  end;
end;

procedure TfrmMaintenance.btnUpdateHotSpotClick(Sender: TObject);
var
  ImageIndex: Integer;
  HotSpotImage: THotSpotImage;
begin
  Screen.Cursor := crHourglass;
  try
    for ImageIndex := 0 to 1 do
    begin
      case ImageIndex of
        0: HotSpotImage := HSIF1;
        1: HotSpotImage := HSIF2;
        2: HotSpotImage := HSIF3;
      end;
      UpdateHotSpot(ImageIndex+1, HotSpotImage);
    end;
  finally
    datHotSpot.Close;
    datHotSpot.Open;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMaintenance.Button1Click(Sender: TObject);
begin
  if sdHotspots.Execute() then
  begin
    HSIF2.HotSpots.LoadFromFile(sdHotSpots.FileName);
  end;
end;

procedure TfrmMaintenance.FormActivate(Sender: TObject);
begin
  PageControl1.TabIndex := 0;
end;

procedure TfrmMaintenance.btnSaveToSqlClick(Sender: TObject);
var
  ImageIndex: Integer;
  HotSpotImage: THotSpotImage;
begin
  if (MessageDlg('This will Delete existing data. Continue?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Screen.Cursor := crHourglass;
    try
      datHotSpot.Close;
      try
        ADOCommand.CommandText := 'DELETE FROM HotSpot ' +
          'UPDATE TableKey SET NextID = 0 ' +
          'WHERE TableName = ' + QuotedStr('HotSpot');
        ADOCommand.Execute;
      except
        on E: Exception do
        begin
          MessageDlg('Cannot empty HotSpot table. Message: ' + e.Message, mtError, [mbOk], 0);
          exit;
        end;
      end;
      datHotSpot.Open;

      for ImageIndex := 0 to 2 do
      begin
        case ImageIndex of
          0: HotSpotImage := HSIF1;
          1: HotSpotImage := HSIF2;
          2: HotSpotImage := HSIF3;
        end;
        LoadSql(ImageIndex+1, HotSpotImage);
      end;
    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TfrmMaintenance.LoadSql(const aPlanID: Integer; const aHSI: THotSpotImage);
var
  i: Integer;
begin
  for I := 0 to aHSI.HotSpots.Count - 1 do
  begin
    with datHotSpot do
    begin
      Append;
      FieldByName('FKOccupierID').AsInteger := 0;
      FieldByName('FKPlanID').AsInteger := aPlanID;
      FieldByName('X').AsInteger := aHSI.HotSpots[i].X;
      FieldByName('Y').AsInteger := aHSI.HotSpots[i].Y;
      FieldByName('Height').AsInteger := aHSI.HotSpots[i].Height;
      FieldByName('Width').AsInteger := aHSI.HotSpots[i].Width;
      Post;
    end;
  end;
end;

procedure TfrmMaintenance.UpdateHotSpot(const aPlanID: integer;
  const aHSI: THotspotImage);
var
  i: Integer;
begin
  for I := 0 to aHSI.HotSpots.Count - 1 do
  begin
    updHotSpot.Parameters.ParamByName('FKOccupierID').Value := 0;
    updHotSpot.Parameters.ParamByName('PlanID').Value := aPlanID;
    updHotSpot.Parameters.ParamByName('X').Value := aHSI.HotSpots[i].X;
    updHotSpot.Parameters.ParamByName('Y').Value := aHSI.HotSpots[i].Y;
    updHotSpot.Parameters.ParamByName('Height').Value := Trunc(edtHeight.Value);
    updHotSpot.Parameters.ParamByName('Width').Value := Trunc(edtWidth.Value);
    updHotSpot.Execute;
  end;
end;

end.
