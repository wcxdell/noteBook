//
//  CreateViewController.m
//  noteBook
//
//  Created by 王长旭 on 15/8/30.
//  Copyright (c) 2015年 王长旭. All rights reserved.
//

#import "CreateViewController.h"
#import "NoteStore.h"
#import "Note.h"

@interface CreateViewController ()

@end

@implementation CreateViewController

- (void)viewDidLoad {
        [super viewDidLoad];
        [self initWithText];
        // Do any additional setup after loading the view, typically from a nib.
        [UIApplication sharedApplication].statusBarHidden = YES;
        self.navigationItem.title = @"详细内容";
        self.textView.text = self.content;
        self.textField.text = self.name;
    

    
        
        
        UIBarButtonItem* rightBn = [[UIBarButtonItem alloc] initWithTitle:@"完成" style:UIBarButtonItemStylePlain target:self action:@selector(finishCreate)];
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
    
    -(void) finishCreate{
        [self.textView resignFirstResponder];
        [self.textField resignFirstResponder];
        NSError *error = nil;
        if ([self.store saveNote:nil title:self.textField.text content:self.textView.text error:&error]) {
            [self.navigationController popViewControllerAnimated:YES];
        } else {
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"保存失败" message:error.localizedDescription preferredStyle:UIAlertControllerStyleAlert];
            [alert addAction:[UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil]];
            [self presentViewController:alert animated:YES completion:nil];
        }

    }
    
    - (IBAction)finish:(id)sender {
        [sender resignFirstResponder];
    }
    
    -(BOOL) prefersStatusBarHidden{
        return true;
    }

    // Do any additional setup after loading the view.

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
