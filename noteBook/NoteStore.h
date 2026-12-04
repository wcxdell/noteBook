#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>
@class Note;
@interface NoteStore : NSObject
@property (nonatomic, strong, readonly) NSManagedObjectContext *context;
- (instancetype)initWithContext:(NSManagedObjectContext *)context;
- (NSArray *)notesWithError:(NSError **)error;
- (BOOL)saveNote:(Note *)note title:(NSString *)title content:(NSString *)content error:(NSError **)error;
@end
