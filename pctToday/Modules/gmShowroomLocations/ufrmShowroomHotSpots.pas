unit ufrmShowroomHotSpots;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.Menus, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.ExtCtrls,
  HotSpotImage, System.UITypes;

type
  TLabelFields = record
    LocationID: Integer;
    Name: String;
  end;

type
  TfrmShowroomHotSpots = class(TForm)
    qryHotSpotID: TFDQuery;
    qryLocationLU: TFDQuery;
    cmdCreateHotspot: TFDCommand;
    datHotSpot: TFDQuery;
    datHotSpotHotSpotID: TFDAutoIncField;
    datHotSpotShowroomLocationID: TIntegerField;
    datHotSpotX: TIntegerField;
    datHotSpotY: TIntegerField;
    datHotSpotHeight: TIntegerField;
    datHotSpotWidth: TIntegerField;
    datHotSpotRoomName: TStringField;
    datHotSpotWallName: TStringField;
    datHotSpotSectionName: TStringField;
    datHotSpotSlotName: TStringField;
    datHotSpotWallDirection: TStringField;
    qryIsHelpdesk: TFDQuery;
    popHotSpot: TPopupMenu;
    popAssignOccupant: TMenuItem;
    popMoveHotspot: TMenuItem;
    N1: TMenuItem;
    popClearLocation: TMenuItem;
    Panel1: TPanel;
    shpFind: TShape;
    Label6: TLabel;
    shpPerson: TShape;
    edtX: TEdit;
    edtY: TEdit;
    btnCreateHotspot: TButton;
    sbFirst: TScrollBox;
    imgFirstFloor: THotSpotImage;
    FDCommand1: TFDCommand;
    timerFind: TTimer;
    timerBlinkRate: TTimer;
    cmdClearLocation: TFDCommand;
    datHotSpotName: TStringField;
    procedure FormShow(Sender: TObject);
    procedure imgFirstFloorHotSpotClick(Sender: TObject; HotSpot: THotSpot);
    procedure imgFirstFloorHotSpotRightClick(Sender: TObject;
      HotSpot: THotSpot);
    procedure imgFirstFloorMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure popMoveHotspotClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure popAssignOccupantClick(Sender: TObject);
    procedure timerFindTimer(Sender: TObject);
    procedure timerBlinkRateTimer(Sender: TObject);
    procedure btnCreateHotspotClick(Sender: TObject);
    procedure popClearLocationClick(Sender: TObject);
    procedure imgFirstFloorHotSpotDblClick(Sender: TObject; HotSpot: THotSpot);
    procedure FormCreate(Sender: TObject);
  private
    FUserID: String;
    FLocationID: integer;
    FPlanImage: THotSpotImage;
    FPlanImages: Array [1..5] of TBitmap;
    FHotSpot: THotSpot;
    FLabelFields: TLabelFields;
    procedure LoadPlanImages;
    procedure LoadPlanImage(aBitMap: TBitMap; aPlanID: Integer);
    procedure GenerateHotSpots;
    function IsHelpdesk(const aUserID: String): boolean;
    function BuildLabelText(aLabelFields: TLabelFields): String;
    procedure DrawOccupierLabel(const aName: String;
      const aRect: TRect; aCanvas: TCanvas);
    function CalcRectSize(const aText: String; var aWidth, AHeight: Integer): Boolean;
    function CreateHotSpot(aRect: TRect; aID: Integer; aName, aHint: String;
      aImage: THotSpotImage): Integer;
    function GetLocationAtHotSpot(aHotSpotID: Integer): Integer;
    procedure GetHotSpots;
    function FindHotSpot: Integer;
    procedure CenterHotSpot;
    { Private declarations }
  public
    { Public declarations }
    property LocationID: integer read FLocationID write FLocationID;
    property UserID: String read FUserID write FUserID;
    procedure FindOnMap;
    procedure MoveNotifyHandler(Sender: TObject);
    procedure AngleTextOut(ACanvas: TCanvas; Angle, X, Y: Integer; Text: string);
  end;

const
  LABEL_FONT_SIZE = 8;
  LABEL_FONT_STYLE = fsBold;
  COLOR_PERSON = clInfoBk;
  COLOR_PRINTER = clWebLightGreen;
  COLOR_FAX = clSkyBlue;
  COLOR_ROOM = clWebLavender;
  COLOR_COPIER = clSilver;
  COLOR_POI = clCream;

var
  frmShowroomHotSpots: TfrmShowroomHotSpots;

implementation

{$R *.dfm}

uses udmShowroomLocations, ufrmMoveHotSpot, ufrmLocationSearch, ufrmLocationEdit;

{ TfrmShowroomHotSpots }

procedure TfrmShowroomHotSpots.AngleTextOut(ACanvas: TCanvas; Angle, X,
  Y: Integer; Text: string);
var
  NewFontHandle, OldFontHandle: HFONT;
  LogRec: TLogFont;
begin
  GetObject(ACanvas.Font.Handle, SizeOf(LogRec), @LogRec);
  LogRec.lfEscapement := Angle * 10;
  LogRec.lfOrientation := LogRec.lfEscapement;
  NewFontHandle := CreateFontIndirect(LogRec);
  OldFontHandle := SelectObject(ACanvas.Handle, NewFontHandle);
  ACanvas.TextOut(X, Y, Text);
  SelectObject(ACanvas.Handle, OldFontHandle);
  DeleteObject(NewFontHandle);
end;

procedure TfrmShowroomHotSpots.btnCreateHotspotClick(Sender: TObject);
var
  sLocation: string;
  ClickedOK: Boolean;
begin
  ClickedOK := InputQuery ('Location Name', 'Name', sLocation);
  if ClickedOK then
  begin
    cmdCreateHotspot.ParamByName('Name').AsString := sLocation;
    cmdCreateHotspot.ParamByName('X').AsInteger := StrToIntDef(edtX.Text,-1);
    cmdCreateHotspot.ParamByName('Y').AsInteger := StrToIntDef(edtY.Text,-1);
    cmdCreateHotspot.Execute();
    GetHotSpots;
  end;
end;

function TfrmShowroomHotSpots.BuildLabelText(
  aLabelFields: TLabelFields): String;
var
  Init: String;
begin
  Result := '** Empty **';

  with aLabelFields do
  begin
    Init := '';
    if (Name <> '') then Init := Name[1];
    Result := Trim(Name);
  end;
end;

function TfrmShowroomHotSpots.CalcRectSize(const aText: String; var aWidth,
  AHeight: Integer): Boolean;
var
  Canvas: TCanvas;
begin
  aWidth := 0;
  aHeight := 0;
  Result := false;

  if (Trim(aText) = '') then exit;

  Canvas := FPlanImage.Picture.Bitmap.Canvas;
  Canvas.Font.Size := LABEL_FONT_SIZE;
  Canvas.Font.Style := [LABEL_FONT_STYLE];

  // Position text starting in upper left corner and size by length of text
  aWidth := Canvas.TextWidth(aText) + 8;
  aHeight := Canvas.TextHeight(aText) + 4;
  Result := true;
end;

procedure TfrmShowroomHotSpots.CenterHotSpot;
begin
  sbFirst.ScrollInView(shpFind);
end;

function TfrmShowroomHotSpots.CreateHotSpot(aRect: TRect; aID: Integer; aName,
  aHint: String; aImage: THotSpotImage): Integer;
var
  HotSpot: THotSpot;
begin
  try
    HotSpot := THotSpot.Create(aImage.HotSpots);
    HotSpot.X := aRect.Left;
    HotSpot.Y := aRect.Top;
    HotSpot.Width := aRect.Right - aRect.Left + 1;
    HotSpot.Height := aRect.Bottom - aRect.Top + 1;
    HotSpot.ID := aID;
    HotSpot.Name := aName;
    HotSpot.Hint := aName;
    HotSpot.HoverColor := clNone;
    HotSpot.ClickColor := clNone;
    HotSpot.SelectedColor := clNone;
    if (aHint <> '') then HotSpot.Hint := HotSpot.Hint + #10 + 'x' + aHint;
    Result := HotSpot.Index;
  except
    Result := -1;
  end;
end;

procedure TfrmShowroomHotSpots.DrawOccupierLabel(const aName: String;
  const aRect: TRect; aCanvas: TCanvas);
var
  DestRect: TRect;
  width, height: Integer;
begin
  aCanvas.Font.Color := clRed;
  aCanvas.Font.Size := LABEL_FONT_SIZE;
  aCanvas.Font.Style := [LABEL_FONT_STYLE];

  if (CalcRectSize(aName, width, height)) then
  begin
    DestRect.Left := aRect.Left;
    DestRect.Top := aRect.Top;
//    DestRect.Right := aRect.Left + width;
    DestRect.Right := aRect.Left + aRect.Width;
    DestRect.Bottom := aRect.Bottom; // height;
    aCanvas.Brush.Color := clYellow;  // Probably empty
    aCanvas.Pen.Color := clBlack;
    aCanvas.Pen.Width := 1;
    aCanvas.Rectangle(DestRect);

    if aRect.Width < aRect.Height then
      aCanvas.TextOut(DestRect.Left - (Length(aName)) - Round((Length(aName))/2), Round((DestRect.Top + DestRect.Bottom) / 2) - 4, aName)
//      AngleTextOut(aCanvas,90,DestRect.Left+2, DestRect.Top + Round((Length(aName)*LABEL_FONT_SIZE) / 2), aName)
    else
      aCanvas.TextOut(DestRect.Left + 4, DestRect.Top + 2, aName);
  end;
end;

function TfrmShowroomHotSpots.FindHotSpot: Integer;
begin
  Result := -1;
  with TFDQuery.Create(nil) do
  begin
    try
      Connection := dmShowroomLocations.conMPCS;
      SQL.Add(
        'SELECT HotSpotID FROM ShowroomLocationHotSpot H ' +
        'WHERE H.ShowroomLocationID = ' + IntToStr(LocationID));
      Open;
      if (RecordCount > 0) then Result := Fields[0].AsInteger;
    finally
      Free;
    end;
  end;
end;

procedure TfrmShowroomHotSpots.FindOnMap;
var
  HotSpotID: Integer;
  LabelText: String;
  width, height: Integer;
begin
  inherited;
  HotSpotID := FindHotSpot;
  if (HotSpotID <> -1) then
  begin
    begin
      with datHotSpot do
      begin
        if (Locate('HotSpotID', HotSpotID, [])) then
        begin
          FLabelFields.LocationID := LocationID;
          FLabelFields.Name := FieldByName('Name').AsString;
          LabelText := BuildLabelText(FLabelFields);

          if (CalcRectSize(LabelText, width, height)) then
          begin
            shpFind.Left := FieldByName('X').AsInteger;
            shpFind.Top := FieldByName('Y').AsInteger;
            shpFind.Width := width;
            shpFind.Height := height;
            shpFind.Visible := true;
            shpFind.Parent := FPlanImage;

            CenterHotSpot;

            TimerBlinkRate.Enabled := true;
            TimerFind.Enabled := true;
          end;
        end;
      end;
    end;
  end else
  begin
    MessageDlg('Cannot find that location.', mtWarning, [mbOk], 0);
    shpFind.Visible := false;
  end;
end;

procedure TfrmShowroomHotSpots.FormCreate(Sender: TObject);
begin
  frmMoveHotSpot.OnNotify := MoveNotifyHandler;
end;

procedure TfrmShowroomHotSpots.FormDestroy(Sender: TObject);
var
  i: Integer;
begin
  inherited;
  for i := Low(FPlanImages) to High(FPlanImages) do
    if Assigned(FPlanImages[i]) then FPlanImages[i].Free;
end;

procedure TfrmShowroomHotSpots.FormShow(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  qryLocationLU.Open;

  shpPerson.Brush.Color := COLOR_PERSON;

  edtX.Visible := IsHelpdesk(FUserID);
  edtY.Visible := edtX.Visible;
  btnCreateHotspot.Visible := edtX.Visible;

  LoadPlanImages;
  GetHotSpots;

  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomHotSpots.GenerateHotSpots;
var
  Rect: TRect;
  LabelText: String;
begin
  FPlanImage.HotSpots.Clear;

  with datHotSpot do
  begin
    Close;
    Open();
    while (not eof) do
    begin
      Rect.Left := FieldByName('X').AsInteger;
      Rect.Top := FieldByName('Y').AsInteger;
      Rect.Right := Rect.Left + FieldByName('Width').AsInteger;
      Rect.Bottom := Rect.Top + FieldByName('Height').AsInteger;

      FLabelFields.LocationID := LocationID;
      FLabelFields.Name := FieldByName('Name').AsString;
      LabelText := BuildLabelText(FLabelFields);

      DrawOccupierLabel(LabelText, Rect, FPlanImage.Picture.Bitmap.Canvas);

      CreateHotSpot(Rect, FieldByName('HotSpotID').AsInteger,
        FieldByName('RoomName').AsString, FieldByName('WallName').AsString, FPlanImage);

      Next;
    end;
    FPlanImage.Repaint;
  end;

end;

procedure TfrmShowroomHotSpots.GetHotSpots;
begin
  FPlanImage := imgFirstFloor;
  LoadPlanImage(FPlanImage.Picture.Bitmap, 1);
  GenerateHotSpots;
end;

function TfrmShowroomHotSpots.GetLocationAtHotSpot(
  aHotSpotID: Integer): Integer;
begin
  Result := -1;
  qryHotSpotID.Close;
  qryHotSpotID.ParamByName('HotSpotID').AsInteger := aHotspotID;
  qryHotSpotID.Open;
  if (qryHotSpotID.RecordCount = 1) then
  begin
    if (not qryHotSpotID.Fields[0].IsNull) then Result := qryHotSpotID.Fields[0].AsInteger;
  end;
end;

procedure TfrmShowroomHotSpots.imgFirstFloorHotSpotClick(Sender: TObject;
  HotSpot: THotSpot);
begin
  FLocationID := GetLocationAtHotSpot(HotSpot.ID);
end;

procedure TfrmShowroomHotSpots.imgFirstFloorHotSpotDblClick(Sender: TObject;
  HotSpot: THotSpot);
begin
  with TfrmLocationEdit.Create(HotSpot.ID) do
  begin
    try
      ShowModal;
      GetHotSpots;
    finally
      Free;
    end;
  end;
end;

procedure TfrmShowroomHotSpots.imgFirstFloorHotSpotRightClick(Sender: TObject;
  HotSpot: THotSpot);
begin
  if Assigned(HotSpot) then
  begin
    FHotSpot := HotSpot;
    FPlanImage.PopupMenu := popHotSpot;
  end;
end;

procedure TfrmShowroomHotSpots.imgFirstFloorMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  edtX.text := IntToStr(x);
  edtY.text := IntToStr(y);
end;

function TfrmShowroomHotSpots.IsHelpdesk(const aUserID: String): boolean;
begin
  Result := False;
  qryIsHelpdesk.Close;
  qryIsHelpdesk.ParamByName('UserID').AsString := aUserID;
  qryIsHelpdesk.Open();
  if qryIsHelpdesk.RecordCount = 1 then
  begin
    Result := qryIsHelpdesk.FieldByName('AllowHelpDesk').AsBoolean;
  end;
  qryIsHelpdesk.Close;
end;

procedure TfrmShowroomHotSpots.LoadPlanImage(aBitMap: TBitMap;
  aPlanID: Integer);
begin
  if (Length(FPlanImages) >= aPlanID) then
  begin
    if Assigned(FPlanImages[aPlanID]) then
      aBitMap.Assign(FPlanImages[aPlanID]);
  end;
end;

procedure TfrmShowroomHotSpots.LoadPlanImages;
begin
  FPlanImages[1] := TBitMap.Create;
  FPlanImages[1].Assign(imgFirstFloor.Picture.Bitmap);
  FPlanImages[1].PixelFormat := pf24bit;
end;

procedure TfrmShowroomHotSpots.MoveNotifyHandler(Sender: TObject);
begin
  GetHotSpots;
end;

procedure TfrmShowroomHotSpots.popAssignOccupantClick(Sender: TObject);
//var
//  iLocationID: Integer;
begin
  inherited;
  if (not Assigned(FHotSpot)) then
  begin
    MessageDlg('You must select a valid location.', mtError, [mbOk], 0);
    exit;
  end;

//  iLocationID := FindLocation('',FHotSpot.ID);
  FindLocation('',FHotSpot.ID);
  GetHotSpots;

//  if (iLocationID <> -1) then
//  begin
//    try
//      FDCommand1.CommandText.Add(
//        'BEGIN TRY '+
//        '  INSERT INTO ShowroomLocationHotSpot VALUES ('+ IntToStr(FHotSpot.ID)+', '+IntToStr(iLocationID)+') '+
//        'END TRY '+
//        'BEGIN CATCH '+
//        ' PRINT '+QuotedStr('Do Nothing')+' '+
//        'END CATCH ');
//      FDCommand1.Execute();
//      GetHotSpots;
//    except
//      on E: Exception do
//      begin
//        MessageDlg('Cannot update location with new occupant. Message: ' +
//          E.Message, mtError, [mbOk], 0);
//      end;
//    end;
//  end;
  FPlanImage.PopupMenu := nil;
end;

procedure TfrmShowroomHotSpots.popClearLocationClick(Sender: TObject);
begin
  if (not Assigned(FHotSpot)) then
  begin
    MessageDlg('You must select a valid location.', mtError, [mbOk], 0);
    exit;
  end;

  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    try
      cmdClearLocation.ParamByName('HotSpotID').AsInteger := FHotSpot.ID;
      cmdClearLocation.Execute();
      GetHotSpots;
    except
      on E: Exception do
      begin
        MessageDlg('Cannot clear location. Message: ' +
          E.Message, mtError, [mbOk], 0);
      end;
    end;
  end;
end;

procedure TfrmShowroomHotSpots.popMoveHotspotClick(Sender: TObject);
begin
  frmMoveHotSpot.HotSpotID := FHotSpot.ID;
  frmMoveHotSpot.Show;
//  with TfrmMoveHotSpot.Create(self, FHotSpot.ID) do
//  begin
//    try
//      ShowModal;
//      if (Changed) then GetHotSpots;
//    finally
//      Free;
//    end;
//  end;
end;

procedure TfrmShowroomHotSpots.timerBlinkRateTimer(Sender: TObject);
begin
  shpFind.Visible := not shpFind.Visible;
end;

procedure TfrmShowroomHotSpots.timerFindTimer(Sender: TObject);
begin
  timerBlinkRate.Enabled := false;
  timerFind.Enabled := false;
end;

end.
