unit ufrmCustomFinishesImages;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.Win.ADODB, cxImage, cxDBEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, JvBaseDlg, JvImageDlg, Vcl.ComCtrls, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, System.StrUtils, JvExExtCtrls, JvImage,
  dxGDIPlusClasses, dxShellDialogs, JclDebug, JvExControls, JvLabel,
  JvDBControls, dxUIAClasses;

type
  TfrmCustomFinishesImages = class(TForm)
    pnlSample: TPanel;
    Panel4: TPanel;
    datSamples: TADODataSet;
    dspSamples: TDataSetProvider;
    cdsSamples: TClientDataSet;
    dsSamples: TDataSource;
    pnlToolBar: TPanel;
    btnSample: TButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    Splitter1: TSplitter;
    pnlSignature: TPanel;
    Panel3: TPanel;
    btnSignature: TButton;
    datSignature: TADODataSet;
    dspSignature: TDataSetProvider;
    cdsSignature: TClientDataSet;
    dsSignature: TDataSource;
    qryJobDocs: TADODataSet;
    cdsSignatureCA_ID: TIntegerField;
    cdsSignatureImageFilename: TStringField;
    cdsSignatureSignature_Image: TGraphicField;
    imgSignature: TcxImage;
    imgSample: TcxImage;
    cdsSamplesCA_ID: TIntegerField;
    cdsSamplesImageFilename: TStringField;
    Timer1: TTimer;
    cdsSignatureLoggedDate: TDateTimeField;
    cdsSignatureLoggedBy: TWideStringField;
    cdsSamplesLoggedDate: TDateTimeField;
    cdsSamplesLoggedBy: TWideStringField;
    procedure FormShow(Sender: TObject);
    procedure cdsSamplesNewRecord(DataSet: TDataSet);
    procedure btnSampleClick(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnSignatureClick(Sender: TObject);
    procedure cdsSignatureNewRecord(DataSet: TDataSet);
    procedure imgSignaturePropertiesEditValueChanged(Sender: TObject);
    procedure imgSamplePropertiesEditValueChanged(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
    FCAID : integer;
    FJobNum: integer;
    FUserID: String;
    function GetJobImagesFolder(const aJobNum: String): String;
  public
    { Public declarations }
    property CAID: integer read FCAID write FCAID;
    property JobNum: integer read FJobNum write FJobNum;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCustomFinishesImages: TfrmCustomFinishesImages;

implementation

{$R *.dfm}

uses udmCustomFinishes;

{ TfrmCustomFinishesImages }

procedure TfrmCustomFinishesImages.acCancelExecute(Sender: TObject);
begin
  if cdsSamples.State in [dsEdit, dsInsert] then cdsSamples.Post;
  if cdsSamples.ChangeCount > 0 then cdsSamples.CancelUpdates;
  imgSample.Clear;

  if cdsSignature.State in [dsEdit, dsInsert] then cdsSignature.Post;
  if cdsSignature.ChangeCount > 0 then cdsSignature.CancelUpdates;
  imgSignature.Clear;

  cdsSamples.Close;
  datSamples.Parameters.ParamByName('CAID').Value := FCAID;
  cdsSamples.Open;

  if FileExists(cdsSamples.FieldByName('ImageFilename').AsString) then
  begin
    imgSample.Picture.LoadFromFile(cdsSamples.FieldByName('ImageFilename').AsString);
  end;

  cdsSignature.Close;
  datSignature.Parameters.ParamByName('CAID').Value := FCAID;
  cdsSignature.Open;
  if FileExists(cdsSignature.FieldByName('ImageFilename').AsString) then
  begin
    imgSignature.Picture.LoadFromFile(cdsSignature.FieldByName('ImageFilename').AsString);
  end;
  Timer1.Enabled := True;
end;

procedure TfrmCustomFinishesImages.acSaveExecute(Sender: TObject);
var
  Filename, FileExt : string;
begin
//  if cdsImages.State in [dsEdit, dsInsert] then cdsImages.Post;
//  if cdsImages.ChangeCount > 0 then cdsImages.ApplyUpdates(0);

  if cdsSamples.State in [dsEdit, dsInsert] then
  begin
    cdsSamples.Post;
    if imgSample.Picture.Graphic = nil then
    begin
      if not(cdsSamples.State in [dsinsert, dsEdit]) then cdsSamples.Edit;
      cdsSamples.FieldByName('ImageFilename').Clear;
      if cdsSamples.State in [dsinsert, dsEdit] then cdsSamples.Post;
      if cdsSamples.ChangeCount > 0 then cdsSamples.ApplyUpdates(0);
    end
    else
    begin
      if ContainsText(imgSample.Picture.Graphic.ClassType.ClassName,'png') then FileExt := '.png'
      else
      if ContainsText(imgSample.Picture.Graphic.ClassType.ClassName,'bitmap') then FileExt := '.bmp'
      else
      if ContainsText(imgSample.Picture.Graphic.ClassType.ClassName,'jpeg') then FileExt := '.jpg'
      else
      if ContainsText(imgSample.Picture.Graphic.ClassType.ClassName,'smart') then FileExt := '.jpg';
      Filename := GetJobImagesFolder(IntToStr(FJobNum))+'\Finishes Samples\'+IntToStr(FCAID)+FileExt;
      if not(cdsSamples.State in [dsinsert, dsEdit]) then cdsSamples.Edit;
      cdsSamples.FieldByName('ImageFilename').AsString := Filename;
      if cdsSamples.State in [dsinsert, dsEdit] then cdsSamples.Post;
      if cdsSamples.ChangeCount > 0 then cdsSamples.ApplyUpdates(0);
      if not(DirectoryExists(ExtractFilePath(Filename))) then ForceDirectories(ExtractFilePath(Filename));
      imgSample.Picture.SaveToFile(FileName);
    end;
  end;

  if cdsSignature.State in [dsEdit, dsInsert] then
  begin
    cdsSignature.Post;
    if imgSignature.Picture.Graphic = nil then
    begin
      if not(cdsSignature.State in [dsinsert, dsEdit]) then cdsSignature.Edit;
      cdsSignature.FieldByName('ImageFilename').Clear;
      if cdsSignature.State in [dsinsert, dsEdit] then cdsSignature.Post;
      if cdsSignature.ChangeCount > 0 then cdsSignature.ApplyUpdates(0);
    end
    else
    begin
      if ContainsText(imgSignature.Picture.Graphic.ClassType.ClassName,'png') then FileExt := '.png'
      else
      if ContainsText(imgSignature.Picture.Graphic.ClassType.ClassName,'bitmap') then FileExt := '.bmp'
      else
      if ContainsText(imgSignature.Picture.Graphic.ClassType.ClassName,'jpeg') then FileExt := '.jpg'
      else
      if ContainsText(imgSignature.Picture.Graphic.ClassType.ClassName,'smart') then FileExt := '.jpg';

      Filename := GetJobImagesFolder(IntToStr(FJobNum))+'\Finishes Signature\'+IntToStr(FCAID)+FileExt;
      if not(cdsSignature.State in [dsinsert, dsEdit]) then cdsSignature.Edit;
      cdsSignature.FieldByName('ImageFilename').AsString := Filename;
      if cdsSignature.State in [dsinsert, dsEdit] then cdsSignature.Post;
      if cdsSignature.ChangeCount > 0 then cdsSignature.ApplyUpdates(0);
      if not(DirectoryExists(ExtractFilePath(Filename))) then ForceDirectories(ExtractFilePath(Filename));
      imgSignature.Picture.SaveToFile(FileName);
    end;
  end;
end;

procedure TfrmCustomFinishesImages.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (cdsSamples.Active) and ((cdsSamples.ChangeCount > 0) or (cdsSamples.State in [dsEdit, dsInsert])) or
    (cdsSignature.Active) and ((cdsSignature.ChangeCount > 0) or (cdsSignature.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCustomFinishesImages.btnSampleClick(Sender: TObject);
begin
  imgSample.LoadFromFile;
end;

procedure TfrmCustomFinishesImages.btnSignatureClick(Sender: TObject);
begin
  imgSignature.LoadFromFile;
end;

procedure TfrmCustomFinishesImages.cdsSamplesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CA_ID').AsInteger := FCAID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmCustomFinishesImages.cdsSignatureNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CA_ID').AsInteger := FCAID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmCustomFinishesImages.FormShow(Sender: TObject);
begin
  cdsSamples.Close;
  datSamples.Parameters.ParamByName('CAID').Value := FCAID;
  cdsSamples.Open;
  if FileExists(cdsSamples.FieldByName('ImageFilename').AsString) then
  begin
    imgSample.Picture.LoadFromFile(cdsSamples.FieldByName('ImageFilename').AsString);
  end;

  cdsSignature.Close;
  datSignature.Parameters.ParamByName('CAID').Value := FCAID;
  cdsSignature.Open;
  if FileExists(cdsSignature.FieldByName('ImageFilename').AsString) then
  begin
    imgSignature.Picture.LoadFromFile(cdsSignature.FieldByName('ImageFilename').AsString);
  end;
end;

function TfrmCustomFinishesImages.GetJobImagesFolder(
  const aJobNum: String): String;
var
  stTopFolder, sServerArray_A, sServerArray_B: String;
  intJobnum: Integer;
begin
  if Length(aJobNum) = 0 then
  begin
    Result := '';
    Abort;
  end;

  if Pos('-', aJobNum) = 0 then
    intJobNum:= StrToInt(aJobNum)
  else
    intJobNum:= StrToInt(LeftStr(aJobNum, (Pos('-', aJobNum)-1)));

  qryJobDocs.Close;
  qryJobDocs.Open;
  if qryJobDocs.RecordCount = 1 then
  begin
    sServerArray_A := qryJobDocs.FieldByName('JobDocsServer1').AsString;
    sServerArray_B := qryJobDocs.FieldByName('JobDocsServer2').AsString;
  end;
  qryJobDocs.Close;

  stTopFolder := sServerArray_A;
  stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
  stTopFolder := stTopFolder + '\' + aJobNum;

  if not DirectoryExists(stTopFolder) then
  begin
    stTopFolder := sServerArray_B;
    stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
    stTopFolder := stTopFolder + '\' + aJobNum;
    Result := stTopFolder
  end
  else
    Result := stTopFolder;
end;

procedure TfrmCustomFinishesImages.imgSamplePropertiesEditValueChanged(
  Sender: TObject);
begin
  cdsSamples.Edit;
end;

procedure TfrmCustomFinishesImages.imgSignaturePropertiesEditValueChanged(
  Sender: TObject);
begin
  cdsSignature.Edit;
end;

procedure TfrmCustomFinishesImages.Timer1Timer(Sender: TObject);
begin
  if cdsSamples.State IN [dsEdit,dsInsert] then cdsSamples.Cancel;
  if cdsSignature.State IN [dsEdit,dsInsert] then cdsSignature.Cancel;
  Timer1.Enabled := False;
end;

end.
