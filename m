Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829957;
	b=K5q4TNncUcgRZZQhmhZkgCY75QdY2mAbzwYJXJYyanibkzR+rjSw+z/VMA9AZZoeRZQE
	 /8UuVig5E0qstVMVhNWrhv5K05FnqWhOQ7rQF3vy0QUuHZ++sCOp4q0Iy6UtpydAYJPrK
	 K2aPmgiWje21XxRHLjHzYWO3TsXPlQSez9TWBtVa5OB4L6mEdPGAWJcomz7CYBQtC9Hmt
	 xYBQFRJ2a07uh0ews3dwlg8dW2xj8Uto9ARSHQKCRBd1SYuA/TavlfYSYoFbS8dLh8Dmd
	 2QLCWM3bfSTRIQ799DS7B5e46ZlRXCAEBs6H5jiQ8I6RoeEGS1+fuCip/UmYoLudqYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829957;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4che91ItMzU/QSMue8CIxswMJy0uGDJiA2KTSRqsSC8=;
	b=mKpvnGE5ALjDZ+Ygsq4/MgAz0zbJn/Eb+i3XEuCSVsK9KxqAArufGNGY4Z6PnYzGEwI+
	 yUvXG7SgEbghzJ0ihkEKgPsLVe6RqIPANhasu7NRjWh6HWC/PaNnWpS5z3tlylWcz4kRM
	 KRDi1XwisudD287r2zgKXiQ1HpIHkqAJzsqszmYBZAPKu2DlexrOYSuYDwkRXDCUEAm7H
	 bK/zMGkE5b7wwC7aJPMJiEiRSaju2Wp4pY1z7M0oF30sRE2AG+SkMPU5R8bkx29c0nRpO
	 M5MrXGRUuB9THBldHcjl3RBlxnBTnfri4Tvz6nPsGY/+2fNTxQ2f/ZA5lL5AawmrABg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LWOOaiPc;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9143606A6B0
	for <ntb@lists.linux.dev>; Wed,  9 Dec 2026 15:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9143606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LWOOaiPc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796829955; x=1828365955;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=4che91ItMzU/QSMue8CIxswMJy0uGDJiA2KTSRqsSC8=;
  b=LWOOaiPcrblELRiirfoksIf93rqR77LSioirtjlr88PKUyf8pvmQVHCE
   GChbrzxqpkHsmiB9BWtqIYMy18NaD28MN2Ei4mQXV780xr5jVAWRhh9mx
   JaxRhp5x7jVeyfd034bS8eJuiALdT99nA+ViP9M5leAv//WPRT4wnxSnw
   cC4mvALXitYffdC1oi/MfDizolDt5hTZ8XOnaK9wuOxBN+BZXPHeKeZeL
   2YNohSTCCwDKexugWk4VspMkGoyrrQLgnntxznO6VVQf6kZFqzzN8cCUZ
   Wf42+swZv2zHM1obruo5/gMF444nth7/Xq3PosXaAWsth7mlmgN/zrsRx
   g==;
X-CSE-ConnectionGUID: QfU5EkNRTm+8cukTOtb4BQ==
X-CSE-MsgGUID: NVta3iPLSbSlpUFSkc10bQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5727591"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5727591"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:25:54 -0800
X-CSE-ConnectionGUID: FdU0YfSjRmO/lGJFY32Ahg==
X-CSE-MsgGUID: ZmiOB3TzS7WXkTuYJSytYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15102810"
Received: from ssimmeri-mobl2.amr.corp.intel.com (HELO [10.125.108.244]) ([10.125.108.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:25:53 -0800
Message-ID: <568ddfeb-b22d-45ae-a9df-85ffd68ac44c@intel.com>
Date: Wed, 9 Dec 2026 08:25:52 -0700
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late
 link cleanup
To: Koichiro Den <den@valinux.co.jp>
Cc: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>, Jon Mason <jdmason@kudzu.us>,
 Allen Hubbe <allenbh@gmail.com>, Logan Gunthorpe <logang@deltatee.com>,
 Frank Li <Frank.Li@kernel.org>, ntb@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
 <axa_BkalxhmrR1nb@z790sl> <41bfe971-aed9-4147-be1d-22c33b8c9f82@intel.com>
 <aximxIOHIYGYMAWw@z790sl>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <aximxIOHIYGYMAWw@z790sl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 8:17 PM, Koichiro Den wrote:
> On Mon, Dec 07, 2026 at 05:52:34PM -0700, Dave Jiang wrote:
>>
>>
>> On 12/7/26 7:25 AM, Koichiro Den wrote:
>>> On Sun, Dec 06, 2026 at 10:09:56AM +0300, Oguzhan KAYNAK wrote:
>>>> ntb_transport can stay link-down after both sides have loaded it. The
>>>> event at probe time sees the link down and queues link_cleanup; the
>>>> peer's link-up queues link_work; if the cleanup runs after that, it
>>>> either cancels link_work, or tears the new link down, or clears the
>>>> scratchpads while the peer writes them. In each case nothing sets the
>>>> link up again until the next link event.
>>>>
>>>> 1/3 orders the two works: link_work does nothing while a link-down's
>>>> cleanup is pending, and the cleanup queues link_work when it is done.
>>>> 2/3 retries link setup on a zero peer MW size instead of giving up.
>>>> 3/3 keeps the scratchpads (except QP_LINKS) in a cleanup before the
>>>> first link-up, so it does not clear what the peer is already writing
>>>> for this link.
>>>>
>>>> What this does not cover, and why it is an RFC: after the link has been
>>>> up, a cleanup still clears all scratchpads and can do so while the peer
>>>> rewrites them on a real bounce. The peer keeps retrying until it reads
>>>> ours, so with 1/3 and 2/3 it normally writes them again, but a clear
>>>> between its last write and its read would leave us with an incomplete
>>>> set; and a clear between the high and low halves of an MW size gives a
>>>> wrong non-zero size for windows of 4 GiB or more, which 2/3 does not
>>>> catch. I did not see either in testing. Also, 3/3 assumes the
>>>> scratchpads hold nothing from an earlier link at probe time, normally
>>>> true after our ntb_transport_free() or a device reset but not after a
>>>> crash or kexec. A clear at probe while the link is still down would
>>>> cover that, unless the peer can write them then. Closing all of this
>>>> seems to need a change to the handshake (a generation number, or
>>>> clearing on the link-down event itself); I would like to hear which
>>>> direction you prefer.
>>>
>>> FWIW, ideally I'd go with the generation number approach, but I suspect that
>>> would take a fair bit of rework around ntb_transport_link_work(). I wonder
>>> how much of v1 would carry over in that case.
>>> Anyhow I'd be interested to hear from Jon, Dave or Allen on this too.
>>
>> Thanks Oguzhan for digging into this, and for qemu-ntb. It made it
>> easy to try a few alternatives.
> 
> I've tried qemu-ntb locally after my last reply, too.
> It's really nice that we can turn every odd case into regression tests as they
> turn up. Thank you, Oguzhan!
> 
>>
>> I think the root issue is that link-down and link-up go to two separate
>> work items that can run in either order. Rather than ordering them with
>> a flag, how about one link work that handles both?
> 
> I also wonderred about a single worker but never got as far as a patch.
> https://lore.kernel.org/r/i3b4kyeuwyjssav2kne5uhxmltwl2bmug2weyfaujxtrwlkuox@ms6ozb55tmz5/
> 
> 053af2b3c6a1 looks good at first glance. Thanks for sharing the PoC :)
> https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git/commit/?h=ntb-linkup-poc&id=053af2b3c6a1

Thanks Koichiro for looking at this!

Oguzhan, if you agree with this direction, feel free to take the concept or patches and continue with it to upstream. Thanks!

DJ


