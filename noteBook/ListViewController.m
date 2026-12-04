#import "ListViewController.h"
#import "ViewController.h"
#import "CreateViewController.h"
#import "AppDelegate.h"
#import "NoteStore.h"
#import "Note.h"
@interface ListViewController ()
@property (nonatomic, strong) NoteStore *store;
@property (nonatomic, copy) NSArray *notes;
@end
@implementation ListViewController
- (void)viewDidLoad {
    [super viewDidLoad]; self.title = @"记事本列表";
    AppDelegate *app = (AppDelegate *)[UIApplication sharedApplication].delegate;
    self.store = [[NoteStore alloc] initWithContext:app.managedObjectContext];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:@"新建" style:UIBarButtonItemStylePlain target:self action:@selector(create)];
}
- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated]; NSError *error = nil;
    NSArray *notes = [self.store notesWithError:&error];
    if (notes) self.notes = notes;
    else {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"读取失败" message:error.localizedDescription preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil]];
        [self presentViewController:alert animated:YES completion:nil];
    }
    [self.tableView reloadData];
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section { return self.notes.count; }
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"NoteCell"];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:@"NoteCell"];
    Note *note = self.notes[indexPath.row]; cell.textLabel.text = note.name; cell.detailTextLabel.text = note.content;
    cell.accessoryType = UITableViewCellAccessoryDetailDisclosureButton; return cell;
}
- (void)tableView:(UITableView *)tableView accessoryButtonTappedForRowWithIndexPath:(NSIndexPath *)indexPath {
    ViewController *detail = [[UIStoryboard storyboardWithName:@"Main" bundle:nil] instantiateViewControllerWithIdentifier:@"editNoteBook"];
    detail.note = self.notes[indexPath.row]; detail.store = self.store;
    [self.navigationController pushViewController:detail animated:YES];
}
- (void)create {
    CreateViewController *editor = [[UIStoryboard storyboardWithName:@"Main" bundle:nil] instantiateViewControllerWithIdentifier:@"createViewController"];
    editor.store = self.store; [self.navigationController pushViewController:editor animated:YES];
}
- (BOOL)prefersStatusBarHidden { return YES; }
@end
