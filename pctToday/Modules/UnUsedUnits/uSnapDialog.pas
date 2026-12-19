unit uSnapDialog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, JPEG, ComObj, IOUtils;

type
  TSnapDialogForm = class(TForm)
    ScrollBox1: TScrollBox;
    Image1: TImage;
    Panel2: TPanel;
    btnEmail: TButton;
    btnSave: TButton;
    btnClose: TButton;
    SaveDialog1: TSaveDialog;
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure btnEmailClick(Sender: TObject);
  private
    FScreenShot: TBitMap;
    procedure BMPToJPG(MyBitmap: TBitmap; JPGName: String);
    { Private declarations }
  public
    { Public declarations }
    procedure SnapShot(activeWindow: bool);
  end;

implementation

{$R *.dfm}

{ TForm3 }

const
  olMailItem = 0;

procedure TSnapDialogForm.BMPToJPG(MyBitmap: TBitmap; JPGName: String);
var
  MyJPEG : TJPEGImage;
begin
  MyJPEG := TJPEGImage.Create;
  try
    try
      MyJPEG.Assign(MyBitmap);
      MyJPEG.SaveToFile(JPGName);
      MyJPEG.CompressionQuality := 50;
    finally
    end;
  finally
    MyJPEG.Free;
  end;
end;

procedure TSnapDialogForm.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TSnapDialogForm.btnEmailClick(Sender: TObject);
var
  Outlook: OleVariant;
  MailItem: Variant;
  tempFilename: String;
begin
  Screen.Cursor := crHourGlass;
  tempFilename := TPath.GetTempFileName;
  BMPToJPG(FScreenShot,tempFilename);
  try
    try
      Outlook := GetActiveOleObject('Outlook.Application');
    except
      Outlook := CreateOleObject('Outlook.Application');
    end;
    try
      MailItem := Outlook.CreateItem(olMailItem);
      MailItem.Subject := 'Chronicle Books ScreenShot';
//      MailItem.Attachments.Add(tempFilename);
      MailItem.HTMLBody := '<body><img src='+tempFilename+'></body>';
      MailItem.Display(true);
    except
      raise;
      Outlook := Unassigned;
    end;
   Outlook := Unassigned;
  finally
    TFile.Delete(tempFilename);
    Screen.Cursor := crDefault;
  end;
end;

procedure TSnapDialogForm.btnSaveClick(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    BMPToJPG(FScreenShot,SaveDialog1.FileName);
  end;
end;

procedure TSnapDialogForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FScreenShot.FreeImage;
  FreeAndNil(FScreenShot);
end;

procedure TSnapDialogForm.FormCreate(Sender: TObject);
begin
  FScreenShot :=TBitmap.Create;
end;

procedure TSnapDialogForm.FormShow(Sender: TObject);
begin
  Image1.Picture.Bitmap.Assign(FScreenShot) ;
end;

procedure TSnapDialogForm.SnapShot(activeWindow: bool);
var
  w,h : integer;
  DC : HDC;
  hWin : Cardinal;
  r : TRect;
begin
  if activeWindow then
  begin
    hWin := GetForegroundWindow;
    dc := GetWindowDC(hWin);
    GetWindowRect(hWin,r);
    w := r.Right - r.Left;
    h := r.Bottom - r.Top;
  end
  else
  begin
    hWin := GetDesktopWindow;
    dc := GetDC(hWin);
    w := GetDeviceCaps (DC, HORZRES);
    h := GetDeviceCaps (DC, VERTRES);
  end;

  try
    FScreenShot.Width := w;
    FScreenShot.Height := h;
    BitBlt(FScreenShot.Canvas.Handle,0,0,FScreenShot.Width,FScreenShot.Height,DC,0,0,SRCCOPY);
  finally
    ReleaseDC(hWin, DC);
  end;
end;

end.
