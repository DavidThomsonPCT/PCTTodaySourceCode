unit PCTPageSetup;

interface

uses
  SysUtils, Classes, Controls, ToolWin, ComCtrls, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns,  dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, dialogs;

type
  TPCTPageSetup = class(TToolButton)
  private
    { Private declarations }
    FdxPrinter: TdxComponentPrinter;
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    procedure Click; override;
  published
    { Published declarations }
    property dxPrinter: TdxComponentPrinter read FdxPrinter write FdxPrinter;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('PCT Components', [TPCTPageSetup]);
end;

{ PCTRefreshButton }

procedure TPCTPageSetup.Click;

begin   
  if FdxPrinter = nil then begin
    MessageDlg('No printer link specified',mtError,[mbOK],0);
    exit;
  end;

  FdxPrinter.PageSetup(nil);

  inherited;
end;

constructor TPCTPageSetup.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ShowHint:= True;
  Hint:= 'Page Setup';
end;

end.

