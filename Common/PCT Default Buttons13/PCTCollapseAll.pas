unit PCTCollapseAll;

interface

uses
  SysUtils, Classes, Controls, ToolWin, ComCtrls, cxGrid,
  cxGridCustomTableView, cxGridDBTableView, dialogs, DB;

type
  TPCTCollapseAll = class(TToolButton)
  private
    { Private declarations }
    FcxGrid: TcxGrid;
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    procedure Click; override;
  published
    { Published declarations }
    property GridLink: TcxGrid read FcxGrid write FcxGrid;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PCT Components', [TPCTCollapseAll]);
end;

{ PCTCollapseAll }

procedure TPCTCollapseAll.Click;

begin   
  inherited;
  if FcxGrid = nil then begin
    MessageDlg('No grid specified',mtError,[mbOK],0);
    exit;
  end;

  if FcxGrid.FocusedView = nil then
    exit;

  with TcxGridDBTableView(FcxGrid.FocusedView).DataController.DataSet do begin
    if (State = dsEdit) or (State = dsInsert) then begin
      MessageDlg('Please finish making changes to the grid and post your data before collapsing groups.', mtError, [mbOK], 0);
      exit;
    end;
  end;

  TcxGridDBTableView(FcxGrid.FocusedView).ViewData.Collapse(True);

  
end;

constructor TPCTCollapseAll.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ShowHint:= True;
  Hint:= 'Collapse All Groups';
end;

end.
