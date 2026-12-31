const chai = require('chai');
const expect = chai.expect;
const Mathematics = require('./src/lib/math.js');
const Utilities = require('./src/lib/utils.js');
const oldNodeJs = typeof process !== 'undefined' &&
                  process.version &&
                  process.version.match(/^v(\d+)/)[1] <= 15 &&
                  typeof window === 'undefined';

describe('Data Files', ()=>{
    it('Should be able to fetch files as utf8', function() {
        Utilities.get_data_file('p0022_names.txt', 'utf8');
    });
    it('Should be able to fetch files as buffer', function() {
        Utilities.get_data_file('p0022_names.txt', 'buffer');
    });
});

describe('Mathematics', ()=>{
    it('Should be able to compute factorials', function() {
        expect(Mathematics.factorial(6)).to.equal(2 * 3 * 4 * 5 * 6);
    });
});

const answers = {
    1: [require('./src/p0001.js'), false],
    2: [require('./src/p0002.js'), false],
    3: [require('./src/p0003.js'), false],
    4: [require('./src/p0004.js'), false],
    5: [require('./src/p0005.js'), false],
    6: [require('./src/p0006.js'), false],
    7: [require('./src/p0007.js'), false],
    8: [require('./src/p0008.js'), false],
    9: [require('./src/p0009.js'), false],
    10: [require('./src/p0010.js'), false],
    11: [require('./src/p0011.js'), false],
    12: [require('./src/p0012.js'), false],
    13: [require('./src/p0013.js'), false],
    14: [require('./src/p0014.js'), false],
    15: [require('./src/p0015.js'), false],
    16: [require('./src/p0016.js'), false],
    17: [require('./src/p0017.js'), false],
    18: [require('./src/p0018.js'), false],
    19: [require('./src/p0019.js'), false],
    20: [require('./src/p0020.js'), false],
    21: [require('./src/p0021.js'), false],
    22: [require('./src/p0022.js'), false],
    23: [require('./src/p0023.js'), false],
    27: [require('./src/p0027.js'), false],
    28: [require('./src/p0028.js'), false],
    34: [require('./src/p0034.js'), false],
    35: [require('./src/p0035.js'), false],
    37: [require('./src/p0037.js'), false],
    41: [require('./src/p0041.js'), false],
    46: [require('./src/p0046.js'), false],
    60: [require('./src/p0060.js'), false],
    67: [require('./src/p0067.js'), false],
    836: [require('./src/p0836.js'), false],
    76: [require('./src/p0076.js'), true],
};

for (let question in answers) {
    if (Object.prototype.hasOwnProperty.call(answers, question)) {
        const formattedQuestion = `${question}`.padStart(4, '0');
        const [module, isSlow] = answers[question];
        const answer = Utilities.get_answer(question);
        const problem = module[`p${formattedQuestion}`];
        describe(`Problem ${formattedQuestion}`, ()=>{
            const timeExpected = (isSlow || oldNodeJs) ? Infinity : (60 * 1000);
            it(`Should equal ${answer}`, function() {
                if (typeof this.timeout !== 'undefined') {
                    this.timeout(timeExpected);
                }
                expect(answer).to.equal(problem());
            }, timeExpected); // pass additional arg for bun test timeout
        });
    }
}
