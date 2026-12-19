unit ufrmSeatingChart;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, cxContainer, HotSpotImage, cxImage, cxDBEdit,
  System.UITypes, cxHyperLinkEdit, ShellApi, dxPSContainerLnk, dxorgcedadv,
  dxorgchr, dxdborgc, dxPScxDBEditorLnks, dxPSTextLnk, dxPSLbxLnk, cxLabel,
  cxDBLabel, dxGDIPlusClasses;

type
  TLabelFields = record
    OccupierTypeID: Integer;
    FirstName: String;
    LastName: String;
    FullName: String;
    LoginID: String;
    Extension: String;
  end;

type
  TfrmSeatingChart = class(TPCTSecureForm)
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxFloor1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    qryHotSpotID: TFDQuery;
    popHotSpot: TPopupMenu;
    popAssignOccupant: TMenuItem;
    popClearLocation: TMenuItem;
    popMoveHotspot: TMenuItem;
    ilLocation: TImageList;
    timerFind: TTimer;
    timerBlinkRate: TTimer;
    datHotSpot: TFDQuery;
    dsEmployee: TDataSource;
    qryEmployeeLU: TFDQuery;
    pnlButton: TPanel;
    shpFind: TShape;
    shpPerson: TShape;
    shpPrinter: TShape;
    shpFax: TShape;
    shpRoom: TShape;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    shpCopier: TShape;
    ckTabloid: TCheckBox;
    cbLabelText: TComboBox;
    btnClose: TButton;
    btnPrint: TButton;
    pnlData: TPanel;
    Label1: TLabel;
    edtSearch: TEdit;
    gbInfo: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    btnFindOnMap: TButton;
    edtDeskPhone: TcxDBTextEdit;
    edtCellPhone: TcxDBTextEdit;
    edtBadgeNumber: TcxDBTextEdit;
    edtExtension: TcxDBTextEdit;
    edtJobTitle: TcxDBTextEdit;
    edtDepartment: TcxDBTextEdit;
    edtFullName: TcxDBTextEdit;
    cxImage1: TcxImage;
    stPlanDesc: TStaticText;
    btnSearch: TButton;
    pnlPlan: TPanel;
    pcPlan: TPageControl;
    tsFirst: TTabSheet;
    sbFirst: TScrollBox;
    imgFirstFloor: THotSpotImage;
    tsSecond: TTabSheet;
    sbSecond: TScrollBox;
    imgSecondFloor: THotSpotImage;
    cmdClearLocation: TFDCommand;
    FDCommand1: TFDCommand;
    datHotSpotHotSpotID: TFDAutoIncField;
    datHotSpotFKPlanID: TIntegerField;
    datHotSpotFKOccupierID: TIntegerField;
    datHotSpotX: TIntegerField;
    datHotSpotY: TIntegerField;
    datHotSpotHeight: TIntegerField;
    datHotSpotWidth: TIntegerField;
    datHotSpotFKTypeID: TIntegerField;
    datHotSpotFirstName: TStringField;
    datHotSpotLastName: TStringField;
    datHotSpotExtension: TStringField;
    datHotSpotFullName: TStringField;
    N1: TMenuItem;
    tsPDS: TTabSheet;
    sbPDS: TScrollBox;
    imgPDS: THotSpotImage;
    cmdCreateHotspot: TFDCommand;
    edtX: TEdit;
    edtY: TEdit;
    btnCreateHotspot: TButton;
    qryIsHelpdesk: TFDQuery;
    Label16: TLabel;
    edtManager: TcxDBTextEdit;
    edtWorkEmail: TcxDBHyperLinkEdit;
    dxFloor1Link1: TdxCustomContainerReportLink;
    dxFloor2: TdxComponentPrinter;
    dxPDS: TdxComponentPrinter;
    dxFloor2Link1: TdxCustomContainerReportLink;
    dxPDSLink1: TdxCustomContainerReportLink;
    tsOrgChart: TTabSheet;
    qryOrgChart: TFDQuery;
    dsOrgChart: TDataSource;
    dbOrgChart: TdxDbOrgChart;
    pmOrgChart: TPopupMenu;
    ExpandAll1: TMenuItem;
    CollapseAll1: TMenuItem;
    qryEmployee: TFDQuery;
    PopupMenu1: TPopupMenu;
    DISCSimpleDEF1: TMenuItem;
    qryPhotoPath: TFDQuery;
    lblEmployeeStatus: TcxDBLabel;
    qryCurrentUser: TFDQuery;
    pnlDisc: TPanel;
    cxLabel1: TcxLabel;
    edtDominance: TcxDBCurrencyEdit;
    cxLabel2: TcxLabel;
    edtInfluence: TcxDBCurrencyEdit;
    cxLabel3: TcxLabel;
    edtSteadiness: TcxDBCurrencyEdit;
    cxLabel4: TcxLabel;
    edtConscientious: TcxDBCurrencyEdit;
    btnDosDonts: TButton;
    pnlOnLeave: TPanel;
    Label17: TLabel;
    qryEOTM: TFDQuery;
    procedure dsEmployeeStateChange(Sender: TObject);
    procedure btnFindOnMapClick(Sender: TObject);
    procedure pcPlanChange(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure edtSearchExit(Sender: TObject);
    procedure edtSearchEnter(Sender: TObject);
    procedure timerFindTimer(Sender: TObject);
    procedure timerBlinkRateTimer(Sender: TObject);
    procedure imgFirstFloorHotSpotClick(Sender: TObject; HotSpot: THotSpot);
    procedure popAssignOccupantClick(Sender: TObject);
    procedure imgFirstFloorHotSpotRightClick(Sender: TObject;
      HotSpot: THotSpot);
    procedure FormDestroy(Sender: TObject);
    procedure cbLabelTextChange(Sender: TObject);
    procedure popClearLocationClick(Sender: TObject);
    procedure popMoveHotspotClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxImage1DblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure sbFirstMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure btnCreateHotspotClick(Sender: TObject);
    procedure imgFirstFloorMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure edtWorkEmailPropertiesStartClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure ExpandAll1Click(Sender: TObject);
    procedure CollapseAll1Click(Sender: TObject);
    procedure btnDosDontsClick(Sender: TObject);
    procedure DISCSimpleDEF1Click(Sender: TObject);
    procedure qryEmployeeAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    FPlanImage: THotSpotImage;
    FOccupierID, FPlanID: integer;
    FHotSpot: THotSpot;
    FPlanImages: Array [1..5] of TBitmap;
    FPlanDesc: String;
    FLabelFields: TLabelFields;
    FEmployee: String;
    function BuildLabelText(aLabelFields: TLabelFields): String;
    function CalcRectSize(const aText: String; var aWidth, AHeight: Integer): Boolean;
    procedure CenterHotSpot;
    function CreateHotSpot(aRect: TRect; aID: Integer; aName, aHint: String;
      aImage: THotSpotImage): Integer;
    procedure DrawOccupierLabel(const aName: String; aOccupierTypeID: Integer;
      const aRect: TRect; aCanvas: TCanvas);
    function FindHotSpot: Integer;
    function FindPlan(aHotSpotID: Integer): Integer;
    procedure GenerateHotSpots;
    procedure GetOccupierRecord(aOccupierID: Integer);
    procedure LoadPlanImage(aBitMap: TBitMap; aPlanID: Integer);
    procedure LoadPlanImages;
    function GetUserAtHotSpot(aHotSpotID: Integer): Integer;
    function IsHelpdesk(const aUserID: String): boolean;
    function GetPhotoPath(): string;
    function GetCurrentUser(const aUserID: String): integer;
  public
    { Public declarations }
    property Empolyee: String read FEmployee write FEmployee;
  end;

const
  LABEL_FONT_SIZE = 11;
  LABEL_FONT_STYLE = fsBold;
  COLOR_PERSON = clInfoBk;
  COLOR_PRINTER = clWebLightGreen;
  COLOR_FAX = clSkyBlue;
  COLOR_ROOM = clWebLavender;
  COLOR_COPIER = clSilver;
  COLOR_POI = clCream;

var
  frmSeatingChart: TfrmSeatingChart;

implementation

uses udmSeatingChart, uGasBinder, ufrmEmployeeSearch, ufrmLargeImageSC,
  ufrmEditOccupier, ufrmMoveHotSpot, ufrmDosDontsViewer, ufrmDISCSimpleDEF;

{$R *.dfm}

type
  TdxCustomOrgChartAccess = class(TdxCustomOrgChart);

procedure TfrmSeatingChart.btnCloseClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmSeatingChart.btnFindOnMapClick(Sender: TObject);
var
  HotSpotID, PlanID: Integer;
  LabelText: String;
  width, height: Integer;
begin
  inherited;
  HotSpotID := FindHotSpot;
  if (HotSpotID <> -1) then
  begin
    if FPlanID = 0  then
      PlanID := FindPlan(HotSpotID)
    else
      PlanID := FPlanID;
    if (PlanID <> -1) then
    begin
      pcPlan.ActivePageIndex := PlanID - 1;
      pcPlanChange(nil);

      with datHotSpot do
      begin
        if (Locate('HotSpotID', HotSpotID, [])) then
        begin
          FLabelFields.FirstName := FieldByName('FirstName').AsString;
          FLabelFields.LastName := FieldByName('LastName').AsString;
          FLabelFields.FullName := FieldByName('FullName').AsString;
          FLabelFields.Extension := FieldByName('Extension').AsString;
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
  end
  else
  begin
    MessageDlg('Cannot find that location.', mtWarning, [mbOk], 0);
    shpFind.Visible := false;
  end;
//  FPlanID := 0;
end;

procedure TfrmSeatingChart.btnPrintClick(Sender: TObject);
begin
  inherited;
  case pcPlan.ActivePageIndex of
    0: dxFloor1.Preview();
    1: dxFloor2.Preview();
    2: dxPDS.Preview();
  end;
end;

procedure TfrmSeatingChart.btnSearchClick(Sender: TObject);
begin
  inherited;
  try
    FOccupierID := FindSomeone(edtSearch.Text,FPlanID);
    GetOccupierRecord(FOccupierID);
    if (qryEmployee.RecordCount > 0) then btnFindOnMapClick(Sender);
  except on E: Exception do
    ShowMessage(E.Message);
  end;
end;

function TfrmSeatingChart.BuildLabelText(aLabelFields: TLabelFields): String;
var
  Init, Ext: String;
begin
  Result := '** Empty **';

  with aLabelFields do
  begin
    if (OccupierTypeID = 1) or (OccupierTypeID = 4) then
    begin
      case (cbLabelText.ItemIndex) of
        0: begin
          Init := '';
          if (LastName <> '') then Init := LastName[1];
          Result := Trim(FullName);
        end;
        1: begin
          Result := Trim(FirstName + ' ' + LastName);
        end;
        2: begin
          Ext := Trim(Extension);
          if (Ext <> '') then Result := Trim(LoginID + ' x' + Ext)
          else Result := Trim(LoginID);
        end;
      end;
    end else
    begin
      // All non-person types
      if (OccupierTypeID <> 0) then
      begin
        Result := Trim(FirstName);
      end;
    end;
  end;
end;

procedure TfrmSeatingChart.btnCreateHotspotClick(Sender: TObject);
begin
  inherited;
  cmdCreateHotspot.ParamByName('FKPlanID').AsInteger := pcPlan.ActivePageIndex + 1;
  cmdCreateHotspot.ParamByName('X').AsInteger := StrToIntDef(edtX.Text,-1);
  cmdCreateHotspot.ParamByName('Y').AsInteger := StrToIntDef(edtY.Text,-1);
  cmdCreateHotspot.Execute();
  pcPlanChange(nil);
end;

procedure TfrmSeatingChart.btnDosDontsClick(Sender: TObject);
var
  frmDosDontsViewer: TfrmDosDontsViewer;
begin
  inherited;
  frmDosDontsViewer := TfrmDosDontsViewer.Create(Self);
  try
    frmDosDontsViewer.PDF := qryEmployee.FieldByName('DoDontLink').AsString;
    frmDosDontsViewer.ShowModal;
  finally
    frmDosDontsViewer.Release;
  end;
end;

function TfrmSeatingChart.CalcRectSize(const aText: String; var aWidth,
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

procedure TfrmSeatingChart.cbLabelTextChange(Sender: TObject);
begin
  inherited;
  pcPlanChange(nil);
end;

procedure TfrmSeatingChart.CenterHotSpot;
var
  sb: TScrollBox;
begin
  case pcPlan.ActivePageIndex of
    0: sb := sbFirst;
    1: sb := sbSecond;
    2: sb := sbPDS;
  end;
  sb.ScrollInView(shpFind);
end;

procedure TfrmSeatingChart.CollapseAll1Click(Sender: TObject);
begin
  inherited;
  dbOrgChart.FullCollapse;
end;

function TfrmSeatingChart.CreateHotSpot(aRect: TRect; aID: Integer; aName,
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

procedure TfrmSeatingChart.cxImage1DblClick(Sender: TObject);
var
  sNewPath, sPhotoName: string;
begin
  inherited;
  with TfrmLargeImageSC.Create(Application) do
  begin
    try
      sNewPath := IncludeTrailingPathDelimiter(GetPhotoPath());
      sPhotoName := ExtractFileName(qryEmployee.FieldByName('PhotoFileName').AsString);

//      PhotoFileName := qryEmployee.FieldByName('PhotoFileName').AsString;
      PhotoFileName := sNewPath+sPhotoName;
      if (ShowModal = mrOk) then Close;
    finally
      Free;
    end;
  end;
end;

procedure TfrmSeatingChart.DISCSimpleDEF1Click(Sender: TObject);
var
  frmDISCSimpleDEF: TfrmDISCSimpleDEF;
begin
  inherited;
  frmDISCSimpleDEF := TfrmDISCSimpleDEF.Create(self);
  try
    frmDISCSimpleDEF.ShowModal;
  finally
    frmDISCSimpleDEF.Release;
  end;
end;

procedure TfrmSeatingChart.DrawOccupierLabel(const aName: String;
  aOccupierTypeID: Integer; const aRect: TRect; aCanvas: TCanvas);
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
    DestRect.Right := aRect.Left + width;
    DestRect.Bottom := aRect.Top + height;

    case aOccupierTypeID of
      1: aCanvas.Brush.Color := COLOR_PERSON;
      2: aCanvas.Brush.Color := COLOR_PRINTER;
      3: aCanvas.Brush.Color := COLOR_FAX;
      4: aCanvas.Brush.Color := COLOR_ROOM;
      5: aCanvas.Brush.Color := COLOR_COPIER;
      6: aCanvas.Brush.Color := COLOR_POI;
    else
        aCanvas.Brush.Color := clYellow;  // Probably empty
    end;

    aCanvas.Pen.Color := clBlack;
    aCanvas.Pen.Width := 1;
    aCanvas.Rectangle(DestRect);
    aCanvas.TextOut(DestRect.Left + 4, DestRect.Top + 2, aName);
  end;
end;

procedure TfrmSeatingChart.dsEmployeeStateChange(Sender: TObject);
begin
  inherited;
  btnFindOnMap.Enabled := (qryEmployee.Active) and (qryEmployee.RecordCount > 0);
end;

procedure TfrmSeatingChart.edtSearchEnter(Sender: TObject);
begin
  inherited;
  btnSearch.Default := true;
end;

procedure TfrmSeatingChart.edtSearchExit(Sender: TObject);
begin
  inherited;
  btnSearch.Default := false;
end;

procedure TfrmSeatingChart.edtWorkEmailPropertiesStartClick(Sender: TObject);
var
  sEmail: string;
begin
  inherited;
  if Length(Trim(edtWorkEmail.Text)) = 0 then exit;

  sEmail := 'mailto:'+Trim(edtWorkEmail.Text);
  ShellExecute(Handle,'open', PChar(sEmail), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmSeatingChart.ExpandAll1Click(Sender: TObject);
begin
  inherited;
  dbOrgChart.FullExpand;
end;

function TfrmSeatingChart.FindHotSpot: Integer;
begin
  Result := -1;
  with TFDQuery.Create(nil) do
  begin
    try
      Connection := dmSeatingChart.conHR;
      SQL.Add(
        'SELECT HotSpotID FROM HotSpot H ' +
        'WHERE H.FKOccupierID = ' + IntToStr(FOccupierID));
//        '  AND FKPlanID = '+IntToStr(FPlanID));
      Open;
      if (RecordCount > 0) then Result := Fields[0].AsInteger;
    finally
      Free;
    end;
  end;
end;

function TfrmSeatingChart.FindPlan(aHotSpotID: Integer): Integer;
begin
  Result := -1;
  with TFDQuery.Create(nil) do
  begin
    try
      Connection := dmSeatingChart.conHR;
      SQL.Add(
        'SELECT FKPlanID FROM HotSpot H ' +
        'WHERE H.HotSpotID = ' + IntToStr(aHotSpotID));
      Open;
      if (RecordCount > 0) then Result := Fields[0].AsInteger;
    finally
      Free;
    end;
  end;
end;

procedure TfrmSeatingChart.FormCreate(Sender: TObject);
begin
  FormRev := '1.0k';
  inherited;
end;

procedure TfrmSeatingChart.FormDestroy(Sender: TObject);
var
  i: Integer;
begin
  inherited;
  for i := Low(FPlanImages) to High(FPlanImages) do
    if Assigned(FPlanImages[i]) then FPlanImages[i].Free;
end;

procedure TfrmSeatingChart.FormShow(Sender: TObject);
begin
  inherited;

  pnlOnLeave.Left := pnlDisc.Left;
  pnlOnLeave.Top := pnlDisc.Top;
  pnlOnLeave.Height := pnlDisc.Height;
  pnlOnLeave.Width := pnlDisc.Width;

  LoadPlanImages;
  Screen.Cursor := crHourGlass;
  qryEmployeeLU.Open;

  shpPerson.Brush.Color := COLOR_PERSON;
  shpPrinter.Brush.Color := COLOR_PRINTER;
  shpFax.Brush.Color := COLOR_FAX;
  shpCopier.Brush.Color := COLOR_COPIER;
  shpRoom.Brush.Color := COLOR_ROOM;

  // Only Dave and Dan can move hotspots.
  popMoveHotSpot.Visible := True;
  pcPlan.ActivePage := tsFirst;
  pcplanChange(nil);

  edtX.Visible := IsHelpdesk(gasBinder.UserID);
  edtY.Visible := edtX.Visible;
  btnCreateHotspot.Visible := edtX.Visible;

//  InitializeLookAndFeelState;
  qryOrgChart.Open();
  dbOrgChart.WidthFieldName  := 'Width';
  dbOrgChart.HeightFieldName := 'Height';
  dbOrgChart.ChAlignFieldName := 'Align_num';
  dbOrgChart.ImAlignFieldName := 'ImageAlign_num';
  dbOrgChart.ShapeFieldName := 'Type_num';
  dbOrgChart.ColorFieldName := 'Color';


  if Length(FEmployee) = 0 then
  begin
    qryEOTM.Close;
    qryEOTM.Open();
    if (qryEOTM.RecordCount = 1) and (Length(qryEOTM.FieldByName('EOTM').AsString) > 0) then
      FEmployee := qryEOTM.FieldByName('EOTM').AsString;
    qryEOTM.Close;
  end;

  FOccupierID := GetCurrentUser(FEmployee);
  GetOccupierRecord(FOccupierID);
  if (qryEmployee.RecordCount > 0) then btnFindOnMapClick(Sender);

  Screen.Cursor := crDefault;
end;

procedure TfrmSeatingChart.GenerateHotSpots;
var
  Rect: TRect;
  OccupierTypeID: Integer;
  LabelText: String;
begin
  FPlanImage.HotSpots.Clear;

  with datHotSpot do
  begin
    Close;
    SQL.Clear;
    SQL.Add(
      'SELECT * FROM HotSpot ' +
      'WHERE FKPlanID = ' + IntToStr(pcPlan.ActivePageIndex + 1));
    Open;
    while (not eof) do
    begin
      Rect.Left := FieldByName('X').AsInteger;
      Rect.Top := FieldByName('Y').AsInteger;
      Rect.Right := Rect.Left + FieldByName('Width').AsInteger;
      Rect.Bottom := Rect.Top + FieldByName('Height').AsInteger;

      OccupierTypeID := 1; //FieldByName('OccupierTypeID').AsInteger;
      FLabelFields.OccupierTypeID := OccupierTypeID;
      FLabelFields.FirstName := FieldByName('FirstName').AsString;
      FLabelFields.LastName := FieldByName('LastName').AsString;
      FLabelFields.FullName := FieldByName('FullName').AsString;
      FLabelFields.Extension := FieldByName('Extension').AsString;
      LabelText := BuildLabelText(FLabelFields);

      DrawOccupierLabel(LabelText, OccupierTypeID, Rect, FPlanImage.Picture.Bitmap.Canvas);

      CreateHotSpot(Rect, FieldByName('HotSpotID').AsInteger,
        FieldByName('LastName').AsString, FieldByName('Extension').AsString, FPlanImage);

      Next;
    end;
    FPlanImage.Repaint;
  end;
end;

function TfrmSeatingChart.GetCurrentUser(const aUserID: String): integer;
begin
  Result := -1;
  qryCurrentUser.Close;
  qryCurrentUser.ParamByName('UserID').AsString := aUserID;
  qryCurrentUser.Open();
  if qryCurrentUser.RecordCount = 1 then
  begin
    Result := qryCurrentUser.FieldByName('EmployeeID').AsInteger;
  end;
  qryCurrentUser.Close;
end;

procedure TfrmSeatingChart.GetOccupierRecord(aOccupierID: Integer);
var
  sNewPath, sPhotoName: string;
begin
  try
    if (qryEmployee.Active) and
       (qryEmployee.FieldByName('EmployeeID').AsInteger = aOccupierID) then
      exit;

    qryEmployee.Close;
    qryEmployee.ParamByName('EmployeeID').AsInteger := aOccupierID;
    qryEmployee.Open;


    sNewPath := IncludeTrailingPathDelimiter(GetPhotoPath());
    sPhotoName := ExtractFileName(qryEmployee.FieldByName('PhotoFileName').AsString);
    cxImage1.Hint := sNewPath+sPhotoName;

    if FileExists(sNewPath+sPhotoName) then
    begin
      cxImage1.Picture.LoadFromFile(sNewPath+sPhotoName);
    end
    else
    begin
      cxImage1.Clear;
    end;

  except on E: Exception do
    ShowMEssage(e.Message);
  end;
end;

function TfrmSeatingChart.GetPhotoPath: string;
begin
  Result := '';
  qryPhotoPath.Close;
  qryPhotoPath.Open();
  if qryPhotoPath.RecordCount = 1 then
  Result := qryPhotoPath.FieldByName('PhotoPath').AsString;
  qryPhotoPath.Close;
end;

function TfrmSeatingChart.GetUserAtHotSpot(aHotSpotID: Integer): Integer;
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

procedure TfrmSeatingChart.imgFirstFloorHotSpotClick(Sender: TObject;
  HotSpot: THotSpot);
begin
  inherited;
  FOccupierID := GetUserAtHotSpot(HotSpot.ID);
  GetOccupierRecord(FOccupierID);
end;

procedure TfrmSeatingChart.imgFirstFloorHotSpotRightClick(Sender: TObject;
  HotSpot: THotSpot);
begin
  inherited;
  if Assigned(HotSpot) then
  begin
    FHotSpot := HotSpot;
    FPlanImage.PopupMenu := popHotSpot;
  end;
end;

procedure TfrmSeatingChart.imgFirstFloorMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  edtX.text := IntToStr(x);
  edtY.text := IntToStr(y);
end;

function TfrmSeatingChart.IsHelpdesk(const aUserID: String): boolean;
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

procedure TfrmSeatingChart.LoadPlanImage(aBitMap: TBitMap; aPlanID: Integer);
begin
  if (Length(FPlanImages) >= aPlanID) then
  begin
    if Assigned(FPlanImages[aPlanID]) then
      aBitMap.Assign(FPlanImages[aPlanID]);
  end;
end;

procedure TfrmSeatingChart.LoadPlanImages;
begin
  FPlanImages[1] := TBitMap.Create;
  FPlanImages[2] := TBitMap.Create;
  FPlanImages[3] := TBitMap.Create;

  FPlanImages[1].Assign(imgFirstFloor.Picture.Bitmap);
  FPlanImages[2].Assign(imgSecondFloor.Picture.Bitmap);
  FPlanImages[3].Assign(imgPDS.Picture.Bitmap);

  FPlanImages[1].PixelFormat := pf24bit;
  FPlanImages[2].PixelFormat := pf24bit;
  FPlanImages[3].PixelFormat := pf24bit;
end;

procedure TfrmSeatingChart.pcPlanChange(Sender: TObject);
begin
  inherited;
  case pcPlan.ActivePageIndex of
    0: begin
      FPlanImage := imgFirstFloor;
      FPlanDesc := 'First Floor';
    end;
    1: begin
      FPlanImage := imgSecondFloor;
      FPlanDesc := 'Second Floor';
    end;
    2: begin
      FPlanImage := imgPDS;
      FPlanDesc := 'PDS';
    end;
  end;

  LoadPlanImage(FPlanImage.Picture.Bitmap, pcPlan.ActivePageIndex + 1);
  stPlanDesc.Caption := FPlanDesc;
  GenerateHotSpots;
end;

procedure TfrmSeatingChart.popAssignOccupantClick(Sender: TObject);
var
  OccupierID, iPLanID: Integer;
begin
  inherited;
  if (not Assigned(FHotSpot)) then
  begin
    MessageDlg('You must select a valid location.', mtError, [mbOk], 0);
    exit;
  end;

  OccupierID := FindSomeone('',iPLanID);

  if (OccupierID <> -1) then
  begin
    try
      FDCommand1.CommandText.Add(
        'UPDATE HotSpot ' +
        'SET FKOccupierID = ' + IntToStr(OccupierID) +
        ' WHERE HotSpotID = ' + IntToStr(FHotSpot.ID));
      FDCommand1.Execute();
      pcPlanChange(nil);
    except
      on E: Exception do
      begin
        MessageDlg('Cannot update location with new occupant. Message: ' +
          E.Message, mtError, [mbOk], 0);
      end;
    end;
  end;
  FPlanImage.PopupMenu := nil;

end;

procedure TfrmSeatingChart.popClearLocationClick(Sender: TObject);
begin
  inherited;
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
      pcPlanChange(nil);
    except
      on E: Exception do
      begin
        MessageDlg('Cannot clear location. Message: ' +
          E.Message, mtError, [mbOk], 0);
      end;
    end;
  end;
end;

procedure TfrmSeatingChart.popMoveHotspotClick(Sender: TObject);
begin
  inherited;
  with TfrmMoveHotSpot.Create(self, FHotSpot.ID) do
  begin
    try
      ShowModal;
      if (Changed) then pcPlanChange(nil);
    finally
      Free;
    end;
  end;
end;

procedure TfrmSeatingChart.qryEmployeeAfterOpen(DataSet: TDataSet);
begin
  inherited;
  btnDosDonts.Enabled := FileExists(DataSet.FieldByName('DoDontLink').AsString);

  pnlOnLeave.Visible:=False;
  pnlDisc.Visible:= True;
  if ContainsText(DataSet.FieldByName('EmployeeStatus').AsString,'Leave') then
  begin
    pnlOnLeave.Visible:= True;
    pnlDisc.Visible:= False;
  end;
end;

procedure TfrmSeatingChart.sbFirstMouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  inherited;
  with (Sender AS TScrollBox).VertScrollBar do
  begin
    Position := ScrollPos - (WheelDelta div 5);
  end; // with
  Handled := True;
end;

procedure TfrmSeatingChart.timerBlinkRateTimer(Sender: TObject);
begin
  inherited;
  shpFind.Visible := not shpFind.Visible;
end;

procedure TfrmSeatingChart.timerFindTimer(Sender: TObject);
begin
  inherited;
  timerBlinkRate.Enabled := false;
  timerFind.Enabled := false;
end;

end.


