//
//  ViewController.m
//  noteBook
//
//  Created by 王长旭 on 15/8/25.
//  Copyright (c) 2015年 王长旭. All rights reserved.
//

#import "ViewController.h"
#import "Note.h"
#import "NoteStore.h"

@interface ViewController ()

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self initWithText];
    // Do any additional setup after loading the view, typically from a nib.
    [UIApplication sharedApplication].statusBarHidden = YES;
    self.navigationItem.title = @"详细内容";
    self.textView.text = self.note.content;
    self.textField.text = self.note.name;
    self.textView.editable = NO;
    self.textField.enabled = NO;
    
    
    UIBarButtonItem* rightBn = [[UIBarButtonItem alloc] initWithTitle:@"编辑" style:UIBarButtonItemStylePlain target:self action:@selector(beginEdit:)];
    self.navigationItem.rightBarButtonItem = rightBn;
    
    
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

-(void) initWithText{
    self.textView.layer.borderWidth = 0.5;
    self.textView.layer.borderColor = [[UIColor lightGrayColor] CGColor];
    self.textView.layer.cornerRadius = 2.0;
    
}

-(void) beginEdit:(id) sender{
    if([[sender title] isEqualToString:@"编辑"]){
        self.textField.enabled = YES;
        self.textView.editable = YES;
        
        self.navigationItem.rightBarButtonItem.title = @"完成";
    }else{
        [self.textView resignFirstResponder];
        [self.textField resignFirstResponder];
        
        NSError *error = nil;
        if (![self.store saveNote:self.note title:self.textField.text content:self.textView.text error:&error]) {
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"保存失败" message:error.localizedDescription preferredStyle:UIAlertControllerStyleAlert];
            [alert addAction:[UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil]];
            [self presentViewController:alert animated:YES completion:nil]; return;
        }
        self.textField.enabled = NO;
        self.textView.editable = NO;
        
        self.navigationItem.rightBarButtonItem.title=@"编辑";
        
    }
}

- (IBAction)finish:(id)sender {
    [sender resignFirstResponder];
}

-(BOOL) prefersStatusBarHidden{
    return true;
}

@end
