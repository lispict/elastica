import unittest
from check_doc_links import issues, report

class Links(unittest.TestCase):
    def test_japanese_and_duplicates(self):
        files = {
            'README.md': '[一](docs/仕様.md#確認する)\n[二](docs/%E4%BB%95%E6%A7%98.md#確認する-1)\n[三](docs/仕様.md#設計)',
            'docs/仕様.md': '## 確認する！\n## 確認する\n設計\n=====',
        }
        self.assertEqual(issues(files, files.__getitem__), {})

    def test_move_and_renamed_heading(self):
        before = {'README.md': '[案内](docs/前.md#旧節)\n[既知](old.md)',
                  'docs/前.md': '# 旧節'}
        moved = {'README.md': before['README.md'], 'docs/後.md': '# 新節'}
        stale = {**moved, 'README.md': moved['README.md'].replace('前.md', '後.md')}
        fixed = {**stale, 'README.md': stale['README.md'].replace('旧節', '新節')}
        inspect = lambda files: issues(files, files.__getitem__)
        self.assertTrue(report(inspect(before), inspect(moved)))
        self.assertTrue(report(inspect(before), inspect(stale)))
        self.assertFalse(report(inspect(before), inspect(fixed)))

    def test_archive_and_examples(self):
        files = {'README.md': '~~~md\n[例](absent.md)\n~~~\n[記録][old]\n\n[old]: docs/archive/記録.md#ある節\n[ない](docs/archive/記録.md#ない節)',
                 'docs/archive/記録.md': '# ある節\n[古い](missing.md)'}
        self.assertEqual(list(issues(files, files.__getitem__)),
                         [('README.md', 'docs/archive/記録.md#ない節', 'missing heading')])

if __name__ == '__main__':
    unittest.main()
