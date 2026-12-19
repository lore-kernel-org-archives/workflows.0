Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682040;
	b=OGmLIa7RS7GHJtN1G9aJsVfG6OPi9oGf/21PFGjv8KME2CGf3gYZ6Lh0oUEEl4JlaguW
	 /Z16/42ghtG8OZr9VGSSPyTINgMKnSrwIvTZ3hETX5W1OZmAxAnq5P6SYCGiPmcgjKXGn
	 9Xkk4BX7RUcyAfA3oow6AGIYLIMq26mir12/INxMhBc74hcA8XYVIX9JAILUripZTbkLR
	 TepAk6FYMBbVX3F0dxfodpMbpZCqHT8nExl3ZVaH4Ex+PhSfbWZMF0W9f9CdSs/msx5Je
	 cmkHv53RyS7K4FGXW9lQAf2GXjloF7SWrnYolphxn9r29icWaYJhCHe7ruLnfuck75w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682040;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KeQHCRv4mNSX7gKJapoSCCcOuJAbjmXmh3owtI7Od2I=;
	b=cG+higwDVAYWNqNV1P+FozY2WnJ9Ibuds/E2GgZ8nlpvP4BrrZOXmntffAUPN5O+Rk9N
	 gjdHSNOJXkk/LPJYf2+f2PizDHxbjxDmFM68RAHSlQWiZuv7DTktNlo4759OzknYqaPIg
	 LIYruLJA4ksBjxAUHAfmPnzbQoGZumyoITVLvHx1nG425Kee6WpF0KX24YjJH4KrFMf29
	 3wuhELaPu06o65/lRv4Mn3jxOVpShvny4TJTLevXDM++0gO1IuIZJbBBxT/TRaZEBKQKT
	 qWVJZCLAfoDmJ9oM776NCosCFEPrp5jA3uzEBSeqVYQ6q2DbH4HFIGWPACHHinf0LPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqrv2xC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9D7606A684;
	Sat, 19 Dec 2026 12:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqrv2xC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 765321F000DB;
	Sat, 19 Dec 2026 12:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797682040;
	bh=KeQHCRv4mNSX7gKJapoSCCcOuJAbjmXmh3owtI7Od2I=;
	h=From:To:Cc:Subject:Date;
	b=aqrv2xC1mIvyiaowMdK+r/CWtGrlOX8eQCD2G2iFoiS/o2IqOx4G2GzY8isGeLixE
	 RbH1ISzk5040ByuzmztxqK16c1Ern42G19dujTuUDDpLACGHkQ/yO2SjfvJJS/b6X8
	 nWJVdwFOkyTXo7FNU164QFAqo5j4LWeqYMneVQtDnCPnVnmqUfIeMrCQUL1fzqGkZ5
	 0KfQ5FqVMOOrJ2uWrrmTDcFCM/1K2jm89mZOgxxNifQAsXcgkb9ndLgaDBIUrYemdb
	 teCIRXVh0RveKeltPNg9moNRzYJzUWDsRH7OynL23YBDQ9HpXzfthYCYKF0sugD947
	 LJZuyRLezk/vQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xetDZ-0000000EP3O-2C7j;
	Sat, 19 Dec 2026 13:07:17 +0100
From: Johan Hovold <johan@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>,
	security@kernel.org
Cc: Willy Tarreau <w@1wt.eu>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH v2 0/2] docs: security-bugs: add key points section
Date: Sat, 19 Dec 2026 13:06:20 +0100
Message-ID: <20261219120622.3432828-1-johan@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add an introductory key points (tl;dr) section to highlight some
important but commonly overlooked instructions when reporting
potential security issues.

Johan


Changes in v2:
 - clarify that findings should always be verified against mainline
   (new)
 - clarify what "mainline" is in parentheses
 - use "git-am format" instead of "properly formatted" (patches)
 - use "when sending" instead of "with" (LLM-assisted reports)
 

Johan Hovold (2):
  docs: security-bugs: always verify against mainline
  docs: security-bugs: add key points section

 Documentation/process/security-bugs.rst | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

-- 
2.56.1

