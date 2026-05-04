import fs from 'fs';
import pdf from 'pdf-parse/lib/pdf-parse.js';

const dataBuffer = fs.readFileSync('D:\\MyCode\\xml\\authentic-view-planning\\sampleData\\sps Templates\\xmlspypro_manual.pdf');

// Extract pages around page 164 (header page number) which is PDF page ~192
const options = {
  pagerender: function(pageData) {
    return pageData.getTextContent().then(function(textContent) {
      let text = '';
      for (let item of textContent.items) {
        text += item.str + ' ';
      }
      return text;
    });
  }
};

pdf(dataBuffer, options).then(function(data) {
  // Split into pages
  const pages = data.text.split(/\f/);
  
  // Look for pages containing "Authentic View" section about inserting/replacing elements
  // The book page 164 maps roughly to PDF pages in the 180-200 range
  for (let i = 150; i < Math.min(220, pages.length); i++) {
    const page = pages[i];
    if (page && (
      page.includes('Inserting') || 
      page.includes('cursor position') ||
      page.includes('Replacing') ||
      page.includes('Authentic View') ||
      page.includes('Copy') ||
      page.includes('Paste') ||
      page.includes('Drag')
    )) {
      console.log(`\n===== PDF PAGE ${i + 1} =====`);
      console.log(page.substring(0, 3000));
    }
  }
}).catch(err => console.error(err));
