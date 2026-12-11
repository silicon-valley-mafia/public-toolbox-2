import Automizer, {
  ISlide,
  ModifyShapeHelper,
  ModifyTextHelper,
  XmlHelper,
} from './index';
import { vd } from './helper/general-helper';

const run = async () => {
  const outputDir = `${__dirname}/../__tests__/pptx-output`;
  const templateDir = `${__dirname}/../__tests__/pptx-templates`;

  const automizer = new Automizer({
    templateDir,
    outputDir,
    verbosity: 0,
    autoImportSlideMasters: false,
    removeExistingSlides: true,
    cleanupPlaceholders: false,
  });

  const pres = automizer
    .loadRoot(`RootTemplate.pptx`)
    .load(`SlidesWithAdditionalMaster.pptx`)
    .load(`EmptySlidePlaceholders.pptx`)
    .addMaster(`SlidesWithAdditionalMaster.pptx`, 2);

  pres.addSlide('EmptySlidePlaceholders.pptx', 2, async (slide) => {
    slide.mergeIntoSlideLayout('Titel und Inhalt');

    slide.addElement(
      'EmptySlidePlaceholders.pptx',
      2,
      '@TitleNoPlaceholder',
      ModifyTextHelper.setText('Test orig add'),
    );

    slide.modifyElement('@TitleNoPlaceholder', [
      ModifyShapeHelper.roundedCorners(1400),
    ]);
    slide.modifyElement('@TitleNoPlaceholder', [
      ModifyTextHelper.setText('Test 1235'),
    ]);
  });

  await pres.write(`mergeIntoSlideLayout.test.pptx`);
};

run().catch((error) => {
  console.error(error);
});
