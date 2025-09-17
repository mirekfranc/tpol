unit hello;

{$MODE OBJFPC}

interface
    procedure HelloWorld();

implementation

uses
    Classes, fpg_base, fpg_main, fpg_form, fpg_label;

type
    TMainForm = class(TfpgForm)
    public
        procedure AfterCreate; override;
    end;

procedure TMainForm.AfterCreate;
begin
    Name := 'MainForm';
    SetPosition(316, 186, 170, 30);
    WindowTitle := 'hello, world';
    CreateLabel(self, 40, 4, 'hello, world');
end;

procedure HelloWorld();
var
   mf: TMainForm;
begin
    fpgApplication.Initialize;
    fpgApplication.CreateForm(TMainForm, mf);
    try
        mf.Show;
        fpgApplication.Run;
    finally
        mf.Free;
    end;
end;

end.
