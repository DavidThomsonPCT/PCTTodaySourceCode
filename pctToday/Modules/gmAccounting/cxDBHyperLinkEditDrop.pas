unit cxDBHyperLinkEditDrop;

{
  Interposer that adds Windows Explorer file drag-and-drop to TcxDBHyperLinkEdit.

  Usage: add this unit to the form's uses clause AFTER cxDBEdit.
  Every TcxDBHyperLinkEdit on that form then accepts a dropped file and writes
  its full path into the bound field. No changes to the .dfm are needed.

  Optional: assign OnFileDrop in code to change the path (e.g. make it relative,
  convert to a file:/// URL) or reject the drop.
}

interface

uses
  Winapi.Windows, Winapi.Messages, Winapi.ShellAPI,
  System.SysUtils, System.Classes, Data.DB,
  cxDBEdit;

type
  TcxFileDropEvent = procedure(Sender: TObject; var FileName: string;
    var Accept: Boolean) of object;

  TcxDBHyperLinkEdit = class(cxDBEdit.TcxDBHyperLinkEdit)
  private
    FOnFileDrop: TcxFileDropEvent;
    procedure WMDropFiles(var Message: TWMDropFiles); message WM_DROPFILES;
  protected
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
    procedure AssignDroppedFile(const AFileName: string); virtual;
  public
    property OnFileDrop: TcxFileDropEvent read FOnFileDrop write FOnFileDrop;
  end;

implementation

const
  WM_COPYGLOBALDATA = $0049;
  MSGFLT_ALLOW_LOCAL = 1;

// Not declared in Winapi.Windows in this Delphi version; available in user32
// since Windows 7.
function ChangeWindowMessageFilterEx(hWnd: HWND; Msg: UINT; Action: DWORD;
  pChangeFilterStruct: Pointer): BOOL; stdcall;
  external user32 name 'ChangeWindowMessageFilterEx';

{ TcxDBHyperLinkEdit }

procedure TcxDBHyperLinkEdit.CreateWnd;
begin
  inherited;
  if csDesigning in ComponentState then
    Exit;

  // If the app runs elevated (e.g. launched from an elevated IDE), UIPI blocks
  // drops from the non-elevated Explorer unless these messages are allowed.
  ChangeWindowMessageFilterEx(Handle, WM_DROPFILES, MSGFLT_ALLOW_LOCAL, nil);
  ChangeWindowMessageFilterEx(Handle, WM_COPYDATA, MSGFLT_ALLOW_LOCAL, nil);
  ChangeWindowMessageFilterEx(Handle, WM_COPYGLOBALDATA, MSGFLT_ALLOW_LOCAL, nil);

  // Registered on the outer editor handle. Drops over the inner edit child
  // window bubble up to the nearest parent with WS_EX_ACCEPTFILES, so this
  // covers the whole control. Re-applied automatically if the handle is
  // recreated, because CreateWnd runs again.
  DragAcceptFiles(Handle, True);
end;

procedure TcxDBHyperLinkEdit.DestroyWnd;
begin
  if HandleAllocated then
    DragAcceptFiles(Handle, False);
  inherited;
end;

procedure TcxDBHyperLinkEdit.WMDropFiles(var Message: TWMDropFiles);
var
  Drop: HDROP;
  Len: UINT;
  FileName: string;
  Accept: Boolean;
begin
  Message.Result := 0;
  Drop := Message.Drop;
  try
    if DragQueryFile(Drop, $FFFFFFFF, nil, 0) = 0 then
      Exit;
    // Only the first file is used; a hyperlink field holds one path.
    Len := DragQueryFile(Drop, 0, nil, 0);
    SetLength(FileName, Len);
    DragQueryFile(Drop, 0, PChar(FileName), Len + 1);
  finally
    DragFinish(Drop);
  end;

  Accept := FileName <> '';
  if Assigned(FOnFileDrop) then
    FOnFileDrop(Self, FileName, Accept);

  if Accept then
    AssignDroppedFile(FileName);
end;

procedure TcxDBHyperLinkEdit.AssignDroppedFile(const AFileName: string);
var
  Field: TField;
begin
  if Properties.ReadOnly then
    Exit;

  Field := DataBinding.Field;
  if (Field = nil) or Field.ReadOnly or (Field.DataSet = nil) or
     not Field.DataSet.CanModify then
    Exit;

  if not (Field.DataSet.State in dsEditModes) then
    Field.DataSet.Edit;

  Field.AsString := AFileName;

  if CanFocus then
    SetFocus;
end;

end.
