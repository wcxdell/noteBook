#import "NoteStore.h"
#import "Note.h"
@implementation NoteStore
- (instancetype)initWithContext:(NSManagedObjectContext *)context { if ((self = [super init])) _context = context; return self; }
- (NSArray *)notesWithError:(NSError **)error {
    NSFetchRequest *request = [NSFetchRequest fetchRequestWithEntityName:@"Note"];
    request.sortDescriptors = @[[NSSortDescriptor sortDescriptorWithKey:@"name" ascending:YES]];
    return [self.context executeFetchRequest:request error:error];
}
- (BOOL)saveNote:(Note *)note title:(NSString *)title content:(NSString *)content error:(NSError **)error {
    title = [title stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (!title.length || ![content stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]].length) {
        if (error) *error = [NSError errorWithDomain:@"NoteStore" code:1 userInfo:@{NSLocalizedDescriptionKey:@"请填写标题和内容"}];
        return NO;
    }
    BOOL inserted = note == nil;
    if (inserted) note = [NSEntityDescription insertNewObjectForEntityForName:@"Note" inManagedObjectContext:self.context];
    NSString *oldTitle = note.name, *oldContent = note.content;
    note.name = title; note.content = content;
    if ([self.context save:error]) return YES;
    if (inserted) [self.context deleteObject:note];
    else { note.name = oldTitle; note.content = oldContent; }
    return NO;
}
@end
